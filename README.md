[![CI](https://github.com/rasyaalh/myportofolio_mobile/actions/workflows/main.yaml/badge.svg)](https://github.com/rasyaalh/myportofolio_mobile/actions/workflows/main.yaml)

# MyPortfolio Mobile

Aplikasi mobile multiplatform berbasis **Flutter** sebagai klien antarmuka portofolio pribadi milik **Rasya Al Hawari** (`2506534176` — Kelas `PBP D`), yang terintegrasi dengan layanan REST API Django (`myportofolio`) pada mata kuliah **Pemrograman Berbasis Platform (CSGE602022)**, Fakultas Ilmu Komputer, Universitas Indonesia, Semester Gasal 2026/2027.

* **Repositori Backend Django:** https://github.com/rasyaalh/myportofolio
* **URL API Ter-deploy (PWS):** https://rasya-al-myportofolio.pws.cs.ui.ac.id
* **Endpoint Bagian Terintegrasi:** `GET /api/v1/experience/`, `POST /api/v1/experience/`, `PATCH /api/v1/experience/<id>/`, `DELETE /api/v1/experience/<id>/`, serta autentikasi token via `POST /api/v1/auth/token/` dan `POST /api/v1/auth/logout/`.

## Cara Menjalankan Proyek Secara Lokal

1. Pastikan **Flutter SDK** dan **Dart SDK** sudah terpasang dan terdaftar pada variabel lingkungan `PATH`.
2. Kloning repositori ini dan masuk ke direktori proyek:
   ```bash
   git clone [https://github.com/rasyaalh/myportofolio_mobile.git](https://github.com/rasyaalh/myportofolio_mobile.git)
   cd myportofolio_mobile
   ```
3. Pasang seluruh dependensi Flutter:
   ```bash
   flutter pub get
   ```
4. Jalankan `build_runner` untuk menghasilkan berkas serialisasi JSON (`lib/models/experience.g.dart`):
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
5. Jalankan aplikasi sesuai target perangkat dengan meneruskan `--dart-define=API_BASE_URL`:
   * **Emulator Android (ke Django lokal `python manage.py runserver`):**
     ```bash
     flutter run
     ```
     *(Secara bawaan `lib/config.dart` mengarah ke `http://10.0.2.2:8000`)*.
   * **Google Chrome / Flutter Web (ke Django lokal):**
     ```bash
     flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000
     ```
   * **Terhadap Backend PWS Ter-deploy:**
     ```bash
     flutter run --dart-define=API_BASE_URL=[https://rasya-al-myportofolio.pws.cs.ui.ac.id](https://rasya-al-myportofolio.pws.cs.ui.ac.id)
     ```
6. Untuk menjalankan pengujian unit dan pemeriksaan statis secara lokal:
   ```bash
   dart format --output=none --set-exit-if-changed .
   flutter analyze
   flutter test
   ```


### Tugas 7

## Pertanyaan Reflektif
1. **Widget tree** adalah struktur hierarki berbentuk pohon yang menyusun seluruh komponen antarmuka (UI) pada aplikasi Flutter. Di dalam Flutter, hampir semua elemen—mulai dari tata letak, teks, ikon, hingga jarak antar-elemen—merupakan *widget* yang tersusun secara bertingkat dari akar (*root*) hingga ke bagian terdalam. Hubungan induk-anak (*parent-child*) bekerja dengan cara widget induk (*parent*) meneruskan batasan ukuran (*constraints*, seperti batas lebar dan tinggi) serta konfigurasi tema ke widget anak (*child* atau `children`). Setelah itu, widget anak menentukan ukurannya sendiri sesuai batasan tersebut dan mengembalikannya ke induk untuk diposisikan di layar.
2. Berikut adalah daftar *widget* yang digunakan dalam proyek aplikasi *mobile* ini beserta fungsinya masing-masing:
  - `MaterialApp`: Menjadi *widget* akar yang membungkus keseluruhan aplikasi, mengatur tema global (`ThemeData`), warna latar *scaffold*, judul aplikasi, dan menentukan halaman utama (`home`).
  - `Scaffold`: Menyediakan kerangka dasar struktur halaman bergaya Material Design, mencakup area `AppBar`, `body`, serta dukungan untuk menampilkan `SnackBar`.
  - `AppBar`: Menampilkan bilah judul di bagian atas halaman beserta ikon identitas aplikasi dengan sudut bawah yang dibuat melengkung.
  - `SingleChildScrollView`: Membungkus konten halaman agar bisa digulir (*scroll*) secara vertikal sehingga tampilan tetap aman dan tidak terpotong (*overflow*) pada layar berukuran kecil.
  - `Center`: Memposisikan *widget* di dalamnya agar berada tepat di tengah ruang yang tersedia.
  - `ConstrainedBox`: Membatasi lebar maksimum area konten (`maxWidth: 700`) agar susunan kartu menu tetap proporsional dan tidak melebar berlebihan saat dibuka melalui layar desktop atau peramban web.
  - `Column`: Menyusun beberapa *widget* anak secara vertikal dari atas ke bawah.
  - `Row`: Menyusun beberapa *widget* anak secara horizontal dari kiri ke kanan.
  - `Expanded`: Membagi ruang kosong di dalam `Row` secara merata dan proporsional untuk setiap kartu informasi (`InfoCard`) agar tidak melebihi batas lebar layar.
  - `Container`: Membungkus *widget* untuk mengatur jarak dalam (`padding`), dekorasi latar gradasi (`BoxDecoration`), sudut melengkung (`BorderRadius`), garis tepi (`Border`), serta efek bayangan (`BoxShadow`).
  - `CircleAvatar`: Menampilkan lingkaran profil berisi inisial pemilik portofolio (`RA`) pada bagian *banner* sambutan.
  - `SizedBox`: Memberikan jarak spasi kosong berukuran tetap antar-komponen baik secara vertikal maupun horizontal.
  - `Text`: Menampilkan teks di layar lengkap dengan pengaturan gaya huruf (`TextStyle`), perataan (`TextAlign`), serta batas jumlah baris (`maxLines`).
  - `Icon`: Menampilkan ikon vektor bawaan dari pustaka Material Icons.
  - `GridView.count`: Menyusun kartu-kartu tombol menu ke dalam tata letak kisi (*grid*) berjumlah 3 kolom dengan rasio ukuran yang terkontrol (`childAspectRatio: 1.1`).
  - `Material`: Menyediakan permukaan dasar berbasis Material Design untuk menerapkan warna latar kartu, elevasi bayangan, dan sudut membulat.
  - `InkWell`: Menangani aksi ketukan pengguna (`onTap`) sekaligus memberikan efek riak sentuhan (*ripple effect*) pada kartu yang bisa ditekan.
  - `SnackBar`: Memunculkan bilah notifikasi sementara (*floating*) di bagian bawah layar ketika pengguna menekan tombol menu atau menyalin NPM.
  - *Custom Stateless Widgets* (`MyApp`, `MyHomePage`, `InfoCard`, `ItemCard`): Komponen modular buatan sendiri yang memisahkan tampilan halaman utama, kartu profil, dan kartu tombol aksi agar kode lebih rapi serta mudah digunakan ulang (*reusable*).
3. `MaterialApp` berfungsi sebagai pembungkus tingkat atas yang menyiapkan standar desain Material Design untuk seluruh bagian aplikasi. *Widget* ini menyediakan berbagai layanan penting yang dibutuhkan hampir setiap halaman, seperti pengelolaan rute navigasi (`Navigator`), pengaturan tema warna dan tipografi (`ThemeData`), arah pembacaan teks (`Directionality`), hingga `ScaffoldMessenger` untuk memunculkan `SnackBar`. Karena layanan-layanan tersebut diakses oleh *widget* di bawahnya melalui pohon konteks, `MaterialApp` umumnya dipasang sebagai *root widget* agar seluruh komponen turunan dapat mewarisi konfigurasi global tersebut secara konsisten.
4. Perbedaan utama keduanya terletak pada kemampuan menyimpan dan mengubah data internal (*state*) selama aplikasi berjalan:
  - `StatelessWidget` bersifat statis dan tidak dapat berubah (*immutable*) setelah dirender. *Widget* ini tidak memiliki objek `State` dan hanya akan dibangun ulang jika data parameter yang dikirim dari induknya berubah. Kita sebaiknya memilih `StatelessWidget` untuk tampilan yang sifatnya tetap dan tidak memutasi data lokal, seperti halaman menu utama (`MyHomePage`), kartu informasi (`InfoCard`), dan tombol menu (`ItemCard`).
  - `StatefulWidget` memiliki objek `State` terpisah yang bersifat dinamis (*mutable*). Saat terjadi perubahan data melalui pemanggilan fungsi `setState()`, Flutter akan membangun ulang bagian antarmuka tersebut agar sesuai dengan kondisi terbaru. Kita perlu menggunakan `StatefulWidget` ketika antarmuka memerlukan interaksi yang mengubah tampilan secara langsung, seperti formulir input teks, tombol penghitung (*counter*), atau daftar data yang dimuat secara asinkron dari API.
5. `BuildContext` adalah objek referensi yang menunjukkan posisi spesifik sebuah *widget* di dalam struktur *widget tree*. Keberadaannya sangat penting karena menjadi penghubung bagi suatu *widget* untuk berkomunikasi dan mengambil data dari *widget* leluhur (*ancestor*) di atasnya. Di dalam metode `build(BuildContext context)`, parameter `context` digunakan untuk mengakses layanan atau konfigurasi bersama di pohon atasnya—misalnya memanggil `Theme.of(context)` untuk mengambil skema warna tema aplikasi atau `ScaffoldMessenger.of(context)` untuk menampilkan `SnackBar` pada `Scaffold` terdekat.
6. *Hot reload* bekerja dengan cara menyuntikkan perubahan kode Dart yang baru disimpan ke dalam Dart Virtual Machine (VM) yang sedang berjalan, lalu membangun ulang *widget tree* dalam hitungan detik **tanpa menghapus nilai `State` aplikasi saat ini**. Sebaliknya, *hot restart* mengompilasi ulang kode Dart dan menjalankan ulang aplikasi dari fungsi `main()`, sehingga **seluruh `State` aplikasi direset kembali ke kondisi awal**. Kita tidak bisa hanya mengandalkan *hot reload* dan harus melakukan **hot restart** saat mengubah nilai variabel global/statis, inisialisasi awal di `initState()`, atau struktur konstruktor utama. Sementara itu, **full restart** (menghentikan proses lalu menjalankan ulang `flutter run`) wajib dilakukan apabila kita menambah pustaka baru di `pubspec.yaml`, menambahkan aset gambar/font, atau mengubah konfigurasi *native* pada folder platform (`android/`, `ios/`, atau `web/`).

## Progress Mingguan
Pada iterasi minggu ketujuh ini, saya memulai pengembangan aplikasi *mobile* portofolio pribadi berbasis Flutter (`myportofolio_mobile`) sebagai kelanjutan dari ekosistem proyek portofolio Django, dengan rincian sebagai berikut:
1. (Tugas 7) Menginisialisasi proyek Flutter baru di repositori GitHub terpisah dan memisahkan kode halaman antarmuka ke dalam berkas `lib/menu.dart` dari berkas utama `lib/main.dart`.
2. (Tugas 7) Mengubah sifat *widget* halaman utama (`MyHomePage`) menjadi `StatelessWidget` dan menampilkan tiga komponen `InfoCard` berisi identitas pribadi secara akurat (NPM `2506534176`, Nama `Rasya Al Hawari`, dan Kelas `PBP D`).
3. (Tugas 7) Memperluas atribut model `ItemHomepage` dengan menambahkan properti `Color color` agar pewarnaan setiap kartu tombol menu dapat dikelola secara modular tanpa percabangan `if-else`.
4. (Tugas 7) Membuat 7 kartu tombol aksi (`ItemCard`) yang disesuaikan dengan seluruh model data pada portofolio Django saya (*Lihat Experience*, *Lihat Achievement*, *Lihat Education*, *Lihat Certification*, *Lihat Contact*, *Tambah Item*, dan *Logout*) dengan warna latar kontras yang berbeda pada setiap tombol.
5. (Tugas 7) Mengintegrasikan aksi ketukan (`InkWell`) yang memunculkan `SnackBar` dengan pesan interaktif `"Kamu telah menekan tombol [Nama Tombol]!"` serta memastikan kebersihan kode menggunakan `flutter analyze` hingga bebas dari peringatan.
6. (Kreativitas) Meningkatkan tampilan UI/UX dengan menerapkan tema latar biru muda (`#EEF5FF`), menambahkan *Hero Banner* profil bergradasi biru dengan avatar inisial, membatasi lebar tampilan desktop menggunakan `ConstrainedBox` agar grid tombol tetap proporsional, mengubah gaya `SnackBar` menjadi model *floating*, serta menambahkan fitur interaktif *Tap-to-Copy* pada kartu NPM.

## AI Disclosure & Refleksi Pemecahan Masalah
Dalam penyelesaian Tugas Individu 7 ini, saya merancang struktur antarmuka, menyesuaikan komponen tombol dengan model data portofolio saya, serta mengimplementasikan kode Flutter secara mandiri berdasarkan panduan Tutorial 08. Selama proses pengerjaan, saya memanfaatkan AI (Gemini) sebagai teman diskusi untuk bertukar pikiran mengenai pengembangan kreativitas UI/UX dan membantu mencari solusi ketika menemui kendala teknis, dengan rincian sebagai berikut:

1. **Diskusi Pengembangan Kreativitas UI/UX:** Saya ingin tampilan portofolio *mobile* terlihat lebih modern namun tetap selaras dengan nuansa biru muda pada aplikasi. Saya berdiskusi dengan AI untuk menentukan kombinasi palet warna kontras yang estetik untuk ketujuh tombol `ItemCard`, serta merancang ide peningkatan UX tambahan seperti penambahan *Hero Banner* profil di bagian atas, desain *AppBar* melengkung, *floating* `SnackBar`, dan fitur salin NPM otomatis saat kartu NPM ditekan.
2. **Penyesuaian Proporsi `GridView.count` di Layar Lebar (Chrome):** Saat menguji aplikasi di peramban Google Chrome, saya sempat bingung karena kartu tombol di dalam `GridView.count` terlihat terlalu besar berbentuk persegi sehingga empat tombol di baris bawah terdorong ke bawah dan tidak langsung terlihat di layar. Setelah berdiskusi dengan AI mengenai cara kerja batasan ukuran (*box constraints*) di Flutter, saya membungkus isi halaman dengan `ConstrainedBox(maxWidth: 700)` dan mengatur `childAspectRatio: 1.1` pada `GridView.count` sehingga seluruh ketujuh kartu dapat tampil proporsional dan rapi di layar.


### Tugas 8

## Pertanyaan Reflektif
1. Ketiga metode navigasi tersebut mengatur tumpukan halaman (*route stack*) di dalam `Navigator` dengan cara yang berbeda:
  - `Navigator.push()` menambahkan halaman baru ke posisi paling atas pada *stack* tanpa menghapus halaman sebelumnya. Jadi, halaman lama tetap tersimpan di bawahnya dan pengguna bisa kembali ke halaman asal dengan tombol *Back* bawaan perangkat atau browser. Metode ini dipakai saat membuka halaman formulir (`ExperienceFormPage` maupun `ProjectFormPage`) lewat kartu aksi di halaman utama.
  - `Navigator.pushReplacement()` menggantikan halaman yang sedang aktif di posisi paling atas dengan halaman tujuan yang baru. Opsi **Home** di dalam `LeftDrawer` menggunakan metode ini supaya saat pengguna kembali ke halaman utama dari halaman formulir, halaman formulirnya langsung tergantikan dan tidak menumpuk riwayat navigasi yang berulang.
  - `Navigator.pop()` mengeluarkan halaman atau dialog paling atas dari *stack* untuk kembali satu tingkat ke tampilan di bawahnya, seperti saat menutup pop-up `AlertDialog` setelah tombol **OK** ditekan.
2. Susunan `Scaffold`, `AppBar`, dan `Drawer` menjaga struktur halaman tetap konsisten karena `Scaffold` menjadi kerangka standar Material Design yang otomatis menaruh bilah judul (`AppBar`) di bagian atas dan menu navigasi (`drawer: const LeftDrawer()`) di sisi kiri secara seragam di seluruh halaman (`MyHomePage`, `ProjectFormPage`, dan `ExperienceFormPage`). Contoh penggunaan warna tema portofolio di lebih dari satu halaman adalah warna biru tua `Color(0xFF1E3A8A)` yang dipakai konsisten pada latar `AppBar` di semua halaman, header `LeftDrawer`, gradasi kartu profil di halaman utama, gradasi *Live Preview Card* di halaman formulir, hingga tombol **Simpan**, serta warna latar lembut `Color(0xFFEEF5FF)` dari `ThemeData.scaffoldBackgroundColor`.
3. Tata letak vertikal (`Column`) yang dibungkus `SingleChildScrollView`, `ConstrainedBox`, dan `Padding` dipilih karena formulir pada layar *mobile* paling nyaman diisi secara berurutan dari atas ke bawah. Ketika ruang layar terbatas—misalnya saat dibuka di layar ponsel yang sempit atau ketika *keyboard* virtual muncul menutupi sebagian layar—`SingleChildScrollView` membuat seluruh area formulir bisa digulir ke bawah sehingga kolom input terbawah dan tombol **Simpan Experience** tetap dapat dijangkau tanpa mengalami *pixel overflow*. Sementara itu, widget pengatur jarak seperti `SizedBox` dan `Padding` menjaga jarak antar-kolom supaya tidak berdempetan, rapi dibaca, dan nyaman ditekan.
4. Saat tombol **Simpan Experience** ditekan, ketiganya bekerja secara berurutan untuk memastikan data yang masuk sudah valid:
  - `GlobalKey<FormState>` (`_formKey`) berperan sebagai kunci akses untuk membaca dan mengontrol kondisi internal widget `Form` dari luar.
  - `_formKey.currentState!.validate()` memicu eksekusi seluruh fungsi `validator` di setiap kolom input secara bersamaan dan hanya mengembalikan `true` jika semua kolom lolos pemeriksaan.
  - `validator` mengecek aturan pada masing-masing kolom dan menampilkan teks pesan kesalahan tepat di bawah kolom terkait apabila isiannya tidak sesuai.
  - Contoh nilai yang ditolak validasi adalah input yang hanya berisi spasi kosong seperti `"   "` pada kolom **Posisi / Peran** (ditolak karena `value.trim().isEmpty`) atau memilih **Tanggal Selesai** yang lebih awal dibanding **Tanggal Mulai** (ditolak oleh pengecekan `_endDate!.isBefore(_startDate!)`). Memilih jenis input atau tipe *keyboard* saja belum cukup karena pengaturan tersebut hanya mengubah tampilan papan ketik di layar, tetapi tidak bisa mencegah pengguna mengirim kolom kosong, teks di luar batas panjang karakter, maupun urutan tanggal yang tidak logis.

## Progress Mingguan
Pada iterasi minggu kedelapan ini, saya melanjutkan pengembangan aplikasi `myportofolio_mobile` dengan menambahkan alur navigasi serta halaman formulir baru untuk bagian **Experience**, dengan rincian sebagai berikut:
1. (Tugas 8) Membuat halaman formulir baru `ExperienceFormPage` pada berkas tersendiri `lib/screens/experience_form.dart` menggunakan `StatefulWidget`, `Form`, dan `GlobalKey<FormState>`.
2. (Tugas 8) Menyediakan 6 elemen input yang disesuaikan dengan model *Experience* pada portofolio saya, yaitu *Posisi / Peran* (`TextFormField`), *Organisasi / Perusahaan* (`TextFormField`), *Jenis Pengalaman* (`DropdownButtonFormField`), *Tanggal Mulai* (`showDatePicker()`), status *Masih berlangsung* (`SwitchListTile`), *Tanggal Selesai* (`showDatePicker()`), dan *Deskripsi Pengalaman* (`TextFormField`).
3. (Tugas 8) Menerapkan validasi input pada seluruh kolom wajib, mulai dari penolakan teks spasi kosong (`trim().isEmpty`), pengecekan panjang karakter minimum dan maksimum, hingga validasi urutan tanggal agar tanggal selesai tidak mendahului tanggal mulai.
4. (Tugas 8) Menghubungkan halaman formulir baru melalui kartu aksi **Tambah Experience** di `MyHomePage` menggunakan `Navigator.push()` serta menambahkan opsi **Add Experience** pada `LeftDrawer` menggunakan `Navigator.pushReplacement()`.
5. (Tugas 8) Menampilkan ringkasan seluruh data pengalaman dalam `AlertDialog` melalui `showDialog()` setelah semua input lolos validasi, lalu mereset formulir saat tombol **OK** ditekan.
6. (Kreativitas) Menambahkan fitur **Live Preview Card** di bagian atas `ExperienceFormPage` yang memperbarui tampilan kartu pratinjau pengalaman secara *real-time* mengikuti setiap perubahan input pengguna.

## AI Disclosure & Refleksi Pemecahan Masalah
Dalam penyelesaian Tugas Individu 8 ini, saya merancang struktur formulir pengalaman, aturan validasi model, serta integrasi navigasi *drawer* dan kartu aksi secara mandiri berdasarkan pola dari Tutorial 09. Selama proses pengerjaan, saya memanfaatkan AI (Gemini) sebagai teman diskusi untuk bertukar ide terkait bagian kreativitas dan membantu mencari solusi saat menemui kendala teknis, dengan rincian sebagai berikut:

1. **Diskusi Pengembangan Kreativitas Live Preview Card:** Supaya tampilan halaman formulir tidak terasa kaku, saya berdiskusi dengan AI mengenai cara menambahkan kartu pratinjau langsung (*Live Preview Card*) di bagian atas `ExperienceFormPage`. Dari diskusi tersebut, saya menyusun kartu pratinjau yang otomatis menyinkronkan setiap ketikan pada `TextFormField`, pilihan `DropdownButtonFormField`, status `SwitchListTile`, serta hasil `showDatePicker()` menggunakan `setState()`.
2. **Integrasi Validasi `showDatePicker()` ke dalam `Form`:** Saat menyusun kolom tanggal mulai dan tanggal selesai, saya sempat bingung bagaimana cara agar pesan kesalahan tanggal (seperti tanggal belum dipilih atau tanggal selesai lebih awal dari tanggal mulai) bisa muncul otomatis bersamaan dengan validasi `TextFormField` ketika tombol **Simpan Experience** ditekan. Setelah berdiskusi dengan AI, saya membungkus widget pemilih tanggal ke dalam `FormField<DateTime>` dengan properti `validator` dan `errorText`, sehingga seluruh validasi tanggal ikut terperiksa saat `_formKey.currentState!.validate()` dijalankan.

---

### Assignment 9

## Pertanyaan Reflektif
1. Menggunakan kelas model bertipe kuat (*strongly-typed*) dengan anotasi `@JsonSerializable(fieldRename: FieldRename.snake)` dan `@JsonKey(includeToJson: false)` jauh lebih aman daripada mengirim `Map<String, dynamic>` mentah langsung dari widget karena seluruh pengecekan tipe data dan pemetaan nama field dilakukan secara otomatis saat kompilasi. Jika kita menyusun `Map` secara manual di banyak tempat, kesalahan kecil seperti salah ketik nama kunci JSON (*typo*), ketidaksesuaian konvensi penamaan antara `camelCase` di Dart (`endedAt`, `starCount`, `isStarred`) dan `snake_case` di Django REST Framework (`ended_at`, `star_count`, `is_starred`), atau tidak sengaja mengirim properti *read-only* seperti `id` saat membuat data baru bisa langsung memicu kegagalan deserialisasi di sisi klien maupun *400 Bad Request* di server. Pada model `Experience` saya, pendekatan ini mencegah *bug* di mana field opsional `ended_at` bernilai `null` (saat pengalaman masih berlangsung) atau nilai default `star_count` dan `starred_by_names` menyebabkan *runtime type error* saat membaca respons JSON, sekaligus memastikan `id` otomatis dikecualikan dari body permintaan `POST` maupun `PATCH`.
2. `Future` yang diteruskan ke `FutureBuilder` wajib diinisialisasi di dalam `initState()` (dan diperbarui secara eksplisit melalui metode `_reload()` saat pengguna melakukan *pull-to-refresh* atau menekan *Retry*) karena metode `build()` di Flutter dapat dipanggil berkali-kali setiap kali ada perubahan tema, ukuran layar, atau animasi navigasi. Jika pemanggilan `context.read<ApiClient>().getExperiences()` diletakkan langsung di dalam `build()`, aplikasi akan mengirim permintaan HTTP `GET` berulang-ulang tanpa henti ke backend Django setiap kali layar di-*render* ulang. Sementara itu, `ApiClient` sebaiknya melempar `ApiException` yang membawa `statusCode` dan pesan error alih-alih mengembalikan `null` pada respons non-2xx agar lapisan UI dapat membedakan penyebab kegagalan secara presisi—misalnya membedakan antara kegagalan jaringan biasa, error validasi `400`, atau sesi token kedaluwarsa `401 Unauthorized` yang mengharuskan aplikasi menghapus sesi lokal (`logout()`) dan mengarahkan pengguna kembali ke `LoginScreen`.
3. `SessionAuthentication` milik Django bekerja secara *stateful* dengan menyimpan ID sesi di server dan mengirim *cookie* sesi (`sessionid`) beserta token CSRF pada setiap permintaan dari browser web. Sebaliknya, `TokenAuthentication` milik DRF bersifat *stateless*: klien menukar kredensial sekali melalui `POST /api/v1/auth/token/` untuk mendapatkan string kunci token unik, lalu menyematkannya di header HTTP `Authorization: Token <key>` pada setiap permintaan API tanpa bergantung pada penyimpanan *cookie* browser maupun validasi CSRF. `myportofolio_mobile` menggunakan `TokenAuthentication` karena klien *mobile* (Android/iOS) dan lintas-origin tidak menggunakan mekanisme *cookie* sesi bawaan browser seperti aplikasi web. Di sisi lain, `SessionAuthentication` tetap dipertahankan pada urutan kedua di `DEFAULT_AUTHENTICATION_CLASSES` backend Django agar antarmuka web portofolio serta panel administrasi `/admin/` tetap dapat diakses secara normal melalui peramban web menggunakan sesi login biasa.
4. Di dalam `.github/workflows/main.yaml`, job `build` yang memanfaatkan *reusable workflow* `VeryGoodOpenSource/very_good_workflows` berperan sebagai gerbang *Continuous Integration* (CI) yang otomatis mengeksekusi `build_runner`, memeriksa kerapian format kode (`dart format`), menjalankan analisis statis (`flutter analyze`), mengeksekusi seluruh rangkaian *unit/widget test* (`flutter test`), serta menghitung cakupan pengujian (*code coverage*). Setelah job `build` lulus seluruh pemeriksaan tersebut, job `build_apk` (`needs: build`) berperan sebagai tahap *Continuous Delivery* (CD) yang mengompilasi aplikasi menjadi berkas rilis Android (`app-release.apk`) dengan menyuntikkan variabel lingkungan `API_BASE_URL` dan mengunggahnya sebagai artefak siap unduh. Berkas hasil generasi `*.g.dart` dimasukkan ke `.gitignore` meskipun dibutuhkan saat CI karena berkas tersebut merupakan kode turunan (*derived code*) yang 100% deterministik dan selalu bisa dibangun ulang secara otomatis dari kelas model sumbernya; mengecualikannya dari Git menjaga riwayat *commit* tetap bersih dari konflik *merge* dan diff ribuan baris kode *boilerplate* setiap kali model diperbarui.

## Progress Mingguan
Pada iterasi minggu kesembilan ini, saya menyelesaikan integrasi penuh aplikasi `myportofolio_mobile` dengan REST API Django (`myportofolio`), autentikasi token, fitur CRUD lengkap untuk bagian **Experience**, serta otomasi CI/CD melalui GitHub Actions, dengan rincian sebagai berikut:
1. (Assignment 9) Menambahkan paket `http`, `provider`, `json_annotation`, `build_runner`, dan `json_serializable`, mengatur pengecualian `*.g.dart` pada `.gitignore` dan `analysis_options.yaml`, serta membuat `lib/config.dart` dengan dukungan `--dart-define=API_BASE_URL`.
2. (Assignment 9) Membuat model `Experience` di `lib/models/experience.dart` beranotasi `@JsonSerializable(fieldRename: FieldRename.snake)` dan `@JsonKey(includeToJson: false)` yang selaras dengan `ExperienceSerializer` pada backend Django, lalu menghasilkan `lib/models/experience.g.dart` via `build_runner`.
3. (Assignment 9) Mengimplementasikan `ApiClient` (`lib/services/api_client.dart`) dan `AuthState` (`lib/services/auth_state.dart`) beserta *route guard* `ensureLoggedIn` (`lib/widgets/auth_guard.dart`) dan halaman `LoginScreen` (`lib/screens/login_screen.dart`), yang disuntikkan ke seluruh *widget tree* menggunakan `MultiProvider`.
4. (Assignment 9) Membangun halaman daftar publik `ExperienceListScreen` menggunakan `FutureBuilder` (diinisialisasi pada `initState()`) dan `RefreshIndicator` yang menangani kondisi *loading*, *error* dengan tombol *Retry*, dan *empty*, serta halaman detail `ExperienceDetailScreen`.
5. (Assignment 9) Menghubungkan `ExperienceFormPage` untuk mengirim permintaan `POST` terautentikasi dengan header `Authorization: Token <key>` dan penanganan error `401`.
6. (Assignment 9) Mengonfigurasi *pipeline* GitHub Actions (`.github/workflows/main.yaml`) menggunakan `very_good_workflows` dan unggah artefak `app-release-apk`, serta menambahkan *badge* status CI di bagian atas `README.md`.
7. (Kreativitas) Menambahkan operasi CRUD penuh berupa fitur ubah data (`PATCH /api/v1/experience/<id>/`) dan hapus data (`DELETE /api/v1/experience/<id>/`) terautentikasi pada `ExperienceDetailScreen` dan `ExperienceFormPage`, tombol pintas `FloatingActionButton` dengan *auto-refresh* pada `ExperienceListScreen`, serta *unit test* komprehensif berbasis `MockClient` di `test/api_client_test.dart`.

## AI Disclosure & Refleksi Pemecahan Masalah
Dalam penyelesaian Individual Assignment 9 ini, saya merancang pemetaan model JSON, arsitektur layanan jaringan (`ApiClient` & `AuthState`), perlindungan rute autentikasi, serta alur CRUD penuh untuk bagian *Experience* berdasarkan pola Tutorial 10. Selama proses pengerjaan, saya memanfaatkan AI (Gemini) sebagai rekan diskusi teknis untuk meninjau kecocokan skema serializer Django dengan model Flutter, merancang pengujian unit `MockClient`, dan membantu mendiagnosis kendala konfigurasi dan *deployment*, dengan rincian analisis kritis berikut:

1. **Sinkronisasi Pilihan Kategori & Skema Serializer Django:** Saat menghubungkan `ExperienceFormPage` ke endpoint `POST /api/v1/experience/`, AI sempat menyarankan kategori umum seperti `Organization` dan `Work`. Setelah saya tinjau ulang berkas `main/models.py` pada proyek Django saya, pilihan `EXPERIENCE_CHOICES` ternyata menggunakan kunci huruf kecil spesifik (`full-time`, `part-time`, `internship`, `research`, `volunteer`, `freelance`). Saya melakukan penyesuaian manual pada `DropdownButtonFormField` di Flutter agar nilai yang dikirim 100% sesuai dengan pilihan model Django sehingga terhindar dari validasi *400 Bad Request*.
2. **Penanganan Kegagalan *Build* PWS & Urutan Migrasi Database:** Saat mengaktifkan `django-cors-headers` dan `rest_framework.authtoken` di server produksi PWS, sempat terjadi `ModuleNotFoundError` karena dependensi baru belum tercatat lengkap di `requirements.txt`, serta `IntegrityError` pada migrasi awal `main` sebelum akun *superuser* pertama dibuat di database PostgreSQL PWS. Melalui evaluasi log server bersama AI, saya memperbaiki daftar paket di `requirements.txt` dan menjalankan `createsuperuser` sebelum `migrate` di terminal PWS hingga endpoint `/api/v1/auth/token/` beroperasi dengan stabil.