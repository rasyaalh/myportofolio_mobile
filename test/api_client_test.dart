import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/services/api_client.dart';

void main() {
  const jsonHeaders = {'content-type': 'application/json; charset=utf-8'};

  group('ApiClient Experience & Auth Tests', () {
    test('getExperiences deserializes snake_case JSON correctly', () async {
      final mockClient = MockClient((request) async {
        expect(request.method, 'GET');
        expect(request.url.path, '/api/v1/experience/');
        return http.Response(
          jsonEncode([
            {
              'id': '11111111-1111-1111-1111-111111111111',
              'title': 'Chairperson — SAMAN UI',
              'category': 'volunteer',
              'description': 'Memimpin organisasi mahasiswa Aceh di UI.',
              'ended_at': null,
              'star_count': 4,
              'is_starred': true,
              'starred_by_names': 'admin',
            },
          ]),
          200,
          headers: jsonHeaders,
        );
      });

      final api = ApiClient(client: mockClient, baseUrl: 'http://test.local');
      final list = await api.getExperiences();

      expect(list, hasLength(1));
      expect(list.first.id, '11111111-1111-1111-1111-111111111111');
      expect(list.first.title, 'Chairperson — SAMAN UI');
      expect(list.first.starCount, 4);
      expect(list.first.isStarred, isTrue);
      expect(list.first.starredByNames, 'admin');
    });

    test(
      'createExperience sends Token header and excludes read-only fields',
      () async {
        final mockClient = MockClient((request) async {
          expect(request.method, 'POST');
          expect(request.url.path, '/api/v1/experience/');
          expect(request.headers['Authorization'], 'Token secret-token-123');

          final body = jsonDecode(request.body) as Map<String, dynamic>;
          expect(body.containsKey('id'), isFalse);
          expect(body.containsKey('star_count'), isFalse);
          expect(body['title'], 'Backend Intern — Tech Corp');

          return http.Response(
            jsonEncode({
              'id': '22222222-2222-2222-2222-222222222222',
              'title': body['title'],
              'category': body['category'],
              'description': body['description'],
              'ended_at': null,
              'star_count': 0,
              'is_starred': false,
              'starred_by_names': '',
            }),
            201,
            headers: jsonHeaders,
          );
        });

        final api = ApiClient(client: mockClient, baseUrl: 'http://test.local');
        final created = await api.createExperience(
          const Experience(
            title: 'Backend Intern — Tech Corp',
            category: 'internship',
            description: 'Membangun REST API berbasis Django.',
          ),
          token: 'secret-token-123',
        );

        expect(created.id, '22222222-2222-2222-2222-222222222222');
        expect(created.category, 'internship');
      },
    );

    test('updateExperience sends PATCH with Token header', () async {
      final mockClient = MockClient((request) async {
        expect(request.method, 'PATCH');
        expect(
          request.url.path,
          '/api/v1/experience/11111111-1111-1111-1111-111111111111/',
        );
        expect(request.headers['Authorization'], 'Token secret-token-123');

        final body = jsonDecode(request.body) as Map<String, dynamic>;
        return http.Response(
          jsonEncode({
            'id': '11111111-1111-1111-1111-111111111111',
            'title': body['title'],
            'category': body['category'],
            'description': body['description'],
            'ended_at': null,
            'star_count': 2,
            'is_starred': false,
            'starred_by_names': '',
          }),
          200,
          headers: jsonHeaders,
        );
      });

      final api = ApiClient(client: mockClient, baseUrl: 'http://test.local');
      final updated = await api.updateExperience(
        '11111111-1111-1111-1111-111111111111',
        const Experience(
          title: 'Updated Role — SAMAN UI',
          category: 'volunteer',
          description: 'Deskripsi yang sudah diperbarui.',
        ),
        token: 'secret-token-123',
      );

      expect(updated.title, 'Updated Role — SAMAN UI');
    });

    test(
      'deleteExperience sends DELETE and throws ApiException on 401',
      () async {
        final mockClient = MockClient((request) async {
          expect(request.method, 'DELETE');
          if (request.headers['Authorization'] == 'Token expired-token') {
            return http.Response(
              '{"detail": "Invalid token."}',
              401,
              headers: jsonHeaders,
            );
          }
          return http.Response('', 204);
        });

        final api = ApiClient(client: mockClient, baseUrl: 'http://test.local');

        await expectLater(
          api.deleteExperience(
            '11111111-1111-1111-1111-111111111111',
            token: 'expired-token',
          ),
          throwsA(
            isA<ApiException>().having((e) => e.statusCode, 'status', 401),
          ),
        );

        await api.deleteExperience(
          '11111111-1111-1111-1111-111111111111',
          token: 'valid-token',
        );
      },
    );
  });
}
