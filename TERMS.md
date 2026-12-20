# Syarat & Ketentuan SeeOS

Berlaku sejak 20 Desember 2026 · SeeOS 1.0 "Aurora"

Dengan mengunduh, memasang, atau memakai SeeOS, kamu dianggap telah membaca dan menyetujui
ketentuan berikut. Jika tidak setuju, jangan unduh atau pakai SeeOS.

## 1. Tentang SeeOS

SeeOS adalah sistem operasi Linux berbasis **Debian 13 "trixie"** dengan desktop **KDE Plasma 6**,
dibuat dan dikelola oleh **ptkrisnaanggara** (Krisna Anggara) sebagai proyek pribadi
sumber terbuka. Kode sumber: <https://github.com/ptkrisnaanggara/SeeOS>.

SeeOS bukan produk resmi Debian, KDE, maupun Apple, dan tidak berafiliasi dengan, disponsori,
atau didukung oleh pihak-pihak tersebut.

## 2. Lisensi

| Bagian | Lisensi |
|---|---|
| Skrip build, konfigurasi, dan applet SeeOS (isi repositori ini) | [GNU GPL versi 2 atau yang lebih baru](LICENSE) |
| Wallpaper, tema warna, dan tema jendela SeeOS | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.id) |
| Nama dan logo SeeOS | © 2026 ptkrisnaanggara, lihat bagian 6 |
| Paket perangkat lunak di dalam ISO (kernel Linux, KDE Plasma, Firefox, dll.) | Lisensi masing-masing paket, tercantum di `/usr/share/doc/<nama-paket>/copyright` |

Applet Launchpad (`org.seeos.launchpad`) adalah turunan dari applet Application Dashboard KDE
karya Eike Hein dan tetap berlisensi GPL-2.0-or-later.

## 3. Tanpa jaminan

SeeOS disediakan **"sebagaimana adanya" (as is)**, tanpa jaminan apa pun, tersurat maupun
tersirat, termasuk jaminan dapat diperjualbelikan atau cocok untuk keperluan tertentu.
Pembuat SeeOS tidak bertanggung jawab atas kerugian apa pun, termasuk kehilangan data,
kerusakan perangkat keras, atau gangguan usaha, yang timbul dari pemakaian SeeOS.

## 4. Tanggung jawab pengguna

- **Cadangkan (backup) data kamu** sebelum memasang SeeOS. Proses instalasi dapat menghapus
  atau mengubah partisi disk.
- Periksa keaslian file ISO dengan `sha256sum -c` memakai file `.sha256` dari halaman rilis
  resmi. Unduh SeeOS hanya dari <https://github.com/ptkrisnaanggara/SeeOS/releases>.
- Kamu bertanggung jawab memakai SeeOS sesuai hukum yang berlaku di tempatmu.
- Pastikan perangkat lunak berbayar atau berlisensi khusus yang kamu pasang sendiri dipakai
  sesuai lisensinya.

## 5. Perangkat lunak pihak ketiga dan firmware

SeeOS menyertakan paket dari arsip Debian, termasuk komponen `contrib`, `non-free`, dan
`non-free-firmware` (firmware Wi-Fi, GPU, audio, dan microcode CPU) agar perangkat keras
umum langsung berfungsi. Firmware non-free tidak bersumber terbuka; pemakaiannya tunduk pada
lisensi dari produsennya masing-masing. Aplikasi yang kamu pasang dari Flathub atau sumber lain
tunduk pada ketentuan penyedianya.

## 6. Merek dagang

- **SeeOS** dan logo SeeOS adalah milik ptkrisnaanggara. Kamu boleh memakainya untuk
  menyebut atau mengulas SeeOS, tetapi tidak untuk mengesankan bahwa produk lain adalah SeeOS
  resmi atau didukung oleh pembuatnya.
- Debian adalah merek dagang milik Software in the Public Interest, Inc. KDE dan Plasma adalah
  merek dagang terdaftar milik KDE e.V. Firefox adalah merek dagang Mozilla Foundation. Linux
  adalah merek dagang terdaftar milik Linus Torvalds. macOS adalah merek dagang milik Apple Inc.
- Penyebutan "ala macOS" hanya menggambarkan gaya tata letak (menu bar, dock, Launchpad).
  SeeOS tidak memakai kode, ikon, atau aset milik Apple.

## 7. Privasi

- SeeOS **tidak mengumpulkan, menyimpan, atau mengirim data pribadi** kamu. Tidak ada
  telemetri atau pelacakan dari SeeOS.
- Beberapa aplikasi bawaan terhubung ke internet untuk fungsinya sendiri, misalnya pembaruan
  paket dari server Debian, Discover/Flathub untuk katalog aplikasi, dan Firefox untuk
  menjelajah web. Koneksi tersebut tunduk pada kebijakan privasi masing-masing penyedia.
- Laporan bug yang kamu kirim lewat GitHub Issues bersifat publik. Jangan sertakan data pribadi
  atau kata sandi di dalamnya.

## 8. Membuat versi turunan

Kamu bebas menyalin, mengubah, dan membagikan SeeOS sesuai GPL-2.0-or-later. Jika kamu
membagikan versi yang sudah diubah:

- Sertakan kode sumber atau tautan ke kode sumber perubahannya, sesuai ketentuan GPL.
- Gunakan nama dan logo yang berbeda, atau tandai dengan jelas bahwa itu bukan rilis resmi SeeOS.
- Cantumkan kredit untuk SeeOS dan proyek-proyek hulu (Debian, KDE).

## 9. Perubahan ketentuan

Ketentuan ini dapat diperbarui sewaktu-waktu. Versi terbaru selalu tersedia di
<https://github.com/ptkrisnaanggara/SeeOS/blob/main/TERMS.md>. Rilis SeeOS yang sudah
diterbitkan tetap tunduk pada ketentuan yang berlaku saat rilis tersebut terbit.

## 10. Kontak

- Laporan bug & saran: <https://github.com/ptkrisnaanggara/SeeOS/issues>
- Pembuat: [@ptkrisnaanggara](https://github.com/ptkrisnaanggara)
