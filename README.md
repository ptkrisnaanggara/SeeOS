<p align="center"><img src="docs/brand/seeos-wordmark.svg" alt="SeeOS" width="420"></p>

**SeeOS** adalah distro Linux custom berbasis **Debian 13 "trixie"** dengan desktop **KDE Plasma 6**,
dibangun memakai [`live-build`](https://live-team.pages.debian.net/live-manual/). Hasilnya berupa
ISO *live* (bisa dicoba tanpa instal) yang bisa diinstal ke disk lewat installer grafis **Calamares**.
Tampilannya terinspirasi macOS: menu bar global di atas, dock mengambang di bawah, dan tombol
jendela "lampu lalu lintas" di kiri.

🌐 **Situs:** <https://ptkrisnaanggara.github.io/SeeOS/> · 📥 **Unduh:** [rilis terbaru](https://github.com/ptkrisnaanggara/SeeOS/releases/latest)

## Screenshot

![Desktop SeeOS](docs/screenshots/01-desktop.jpg)

| | |
|---|---|
| ![Menu aplikasi](docs/screenshots/02-menu.jpg) | ![Launchpad](docs/screenshots/03-launchpad.jpg) |
| Menu aplikasi dari logo SeeOS di menu bar | Launchpad: semua aplikasi dalam satu grid, dengan pencarian |
| ![Dolphin & Konsole](docs/screenshots/04-apps.jpg) | ![Tentang sistem](docs/screenshots/05-about.jpg) |
| Global menu (menu Kate di menu bar), fastfetch dengan logo SeeOS | Pusat Info — "Tentang Sistem Ini" |
| ![Installer](docs/screenshots/06-installer.jpg) | ![Tentang SeeOS](docs/screenshots/07-about-seeos.jpg) |
| Installer Calamares bertema gelap* | Jendela "Tentang SeeOS": pembuat, lisensi, ketentuan |

<sub>Diambil dari rootfs SeeOS 1.0 yang dijalankan di display virtual (sesi Plasma X11, render
perangkat lunak). \*Peringatan merah di installer muncul karena lingkungan screenshot tidak punya disk.</sub>

## Fitur

| Bagian | Isi |
|---|---|
| Basis | Debian 13 trixie (amd64), repo `main contrib non-free non-free-firmware` |
| Desktop | KDE Plasma 6 (Wayland default), SDDM, KWin |
| Tampilan | Look-and-Feel `org.seeos.desktop` ala macOS: menu bar atas (logo SeeOS, global menu, tray, jam), dock mengambang (Launchpad, aplikasi, Tong Sampah), dekorasi Aurorae *SeeOS* dengan tombol tutup/minimalkan/maksimalkan di kiri, skema warna gelap *SeeOS* (aksen biru), ikon Breeze Dark |
| Branding | Logo, wallpaper, `os-release` (`ID=seeos`, `ID_LIKE=debian`), latar SDDM & layar kunci, Plymouth Breeze, GRUB `SeeOS` |
| Aplikasi | Dolphin, Konsole, Kate, Firefox ESR, Okular, Gwenview, Spectacle, Ark, KCalc, Partition Manager, Discover + Flatpak (Flathub aktif), fastfetch dengan logo SeeOS |
| Hardware | Firmware Wi-Fi/GPU/audio (non-free-firmware), microcode Intel & AMD, PipeWire, Bluetooth, CUPS |
| Installer | Calamares bertema gelap SeeOS, dijalankan lewat `seeos-install` |
| Boot | BIOS (syslinux) + UEFI (GRUB, Secure Boot via shim) |

## Cara build

### Opsi 1 — Docker (disarankan, jalan di distro apa pun)

Butuh Docker dan ±25 GB ruang disk kosong.

```bash
./build.sh          # atau: make iso
```

ISO jadi di `out/seeos-<versi>-amd64.hybrid.iso` beserta file `.sha256`.
Paket `.deb` yang diunduh disimpan di volume Docker `seeos-apt-cache`, jadi build berikutnya lebih cepat.

### Opsi 2 — Langsung di host Debian 13

```bash
sudo apt install live-build
sudo lb clean && sudo lb config && sudo lb build
```

### Opsi 3 — GitHub Actions

Workflow `.github/workflows/build-iso.yml`:
- **Run workflow** (manual) → ISO tersedia sebagai *artifact*.
- Push tag `v*` (mis. `git tag v1.0 && git push --tags`) → ISO otomatis dilampirkan ke GitHub Release.
  Karena batas aset Release 2 GiB, ISO yang lebih besar dipecah; gabungkan dengan
  `cat seeos-*.iso.part-* > seeos.iso` lalu cek dengan `sha256sum -c`.

## Mencoba ISO

- **VM**: `make test-vm` (QEMU + UEFI), atau VirtualBox/GNOME Boxes.
- **USB**: `sudo dd if=out/seeos-1.0-amd64.hybrid.iso of=/dev/sdX bs=4M status=progress oflag=sync`
  (atau pakai Ventoy / balenaEtcher).
- Sesi live login otomatis sebagai user `seeos` (tanpa password). Jalankan **Install SeeOS** dari menu untuk instal.

## Struktur proyek

```
seeos.conf                    # Nama, versi, bahasa, zona waktu, user live  ← mulai kustomisasi di sini
auto/config                   # Opsi live-build (distribusi, bootloader, parameter boot)
config/package-lists/         # Daftar paket yang dimasukkan ke ISO
config/hooks/normal/          # Skrip yang dijalankan di dalam chroot saat build
  0100-seeos-assets           #   render logo/wallpaper SVG → PNG, susun /etc/xdg/kdeglobals
  0200-seeos-os-release       #   identitas OS (os-release, /etc/issue)
  0300-seeos-calamares        #   branding installer
  0400-seeos-flatpak          #   tambahkan Flathub
  0500-seeos-boot             #   tema Plymouth
config/includes.chroot/       # File yang disalin apa adanya ke sistem
  etc/xdg/                    #   default KDE untuk semua user (tema, warna, kursor, layar kunci)
  usr/share/plasma/look-and-feel/org.seeos.desktop/   # tema global + tata letak panel
  usr/share/color-schemes/SeeOS.colors                # skema warna
  usr/share/seeos/wallpaper.svg                       # sumber wallpaper
docs/brand/                   # logo resmi (SVG) + gambar asli
docs/index.html               # situs GitHub Pages (sumber: branch main, folder /docs)
LICENSE, TERMS.md             # lisensi GPL-2.0 serta syarat & ketentuan (ikut disalin ke ISO)
  usr/share/icons/hicolor/scalable/apps/seeos-logo.svg# logo (versi wordmark di usr/share/seeos/)
  usr/share/aurorae/themes/SeeOS/                     # dekorasi jendela (tombol lampu lalu lintas)
  etc/xdg/fastfetch/ + usr/share/seeos/fastfetch-logo.txt  # logo & warna fastfetch
  usr/bin/seeos-install                               # peluncur Calamares bertema
  usr/bin/seeos-about                                 # jendela "Tentang SeeOS"
  usr/share/plasma/plasmoids/org.seeos.launchpad/     # applet Launchpad (grid semua aplikasi)
  etc/calamares/branding/seeos/                       # branding installer
docker/                       # Lingkungan build (Dockerfile + entrypoint)
```

## Kustomisasi cepat

| Ingin mengubah… | Edit |
|---|---|
| Nama/versi/codename | `seeos.conf` |
| Bahasa/keyboard/zona waktu sesi live | `seeos.conf` (`SEEOS_LOCALE`, `SEEOS_KEYBOARD`, `SEEOS_TIMEZONE`) |
| Menambah/menghapus aplikasi | `config/package-lists/seeos-desktop.list.chroot` |
| Warna sistem | `config/includes.chroot/usr/share/color-schemes/SeeOS.colors` |
| Wallpaper | `config/includes.chroot/usr/share/seeos/wallpaper.svg` (SVG, 16:9) |
| Logo | `…/icons/hicolor/scalable/apps/seeos-logo.svg` + `…/usr/share/seeos/seeos-wordmark*.svg` |
| Tombol & bingkai jendela | `config/includes.chroot/usr/share/aurorae/themes/SeeOS/` |
| Menu bar, isi dock, posisi widget | `…/look-and-feel/org.seeos.desktop/contents/layouts/org.kde.plasma.desktop-layout.js` |
| Menjalankan perintah saat build | tambah file `config/hooks/normal/NNNN-nama.hook.chroot` (executable) |

Pengaturan di `/etc/xdg` dan tata letak panel hanya berlaku untuk **user baru** (yang belum punya
`~/.config`). Untuk menguji ulang di sistem yang sudah ada, buat user baru atau jalankan
`plasma-apply-lookandfeel -a org.seeos.desktop --resetLayout`.

## Cek sebelum commit

```bash
make lint   # shellcheck + validasi JSON & JS
```

## Tentang

| | |
|---|---|
| Nama | SeeOS 1.0 "Aurora" |
| Pembuat & pengelola | [**ptkrisnaanggara**](https://github.com/ptkrisnaanggara) (Krisna Anggara) |
| Basis | Debian 13 "trixie" + KDE Plasma 6 |
| Status | Proyek pribadi sumber terbuka, bukan produk resmi Debian, KDE, maupun Apple |
| Unduh | [Halaman rilis](https://github.com/ptkrisnaanggara/SeeOS/releases) (selalu cek `sha256sum -c`) |
| Laporan bug & saran | [GitHub Issues](https://github.com/ptkrisnaanggara/SeeOS/issues) |

Di dalam SeeOS, info ini juga tersedia lewat aplikasi **Tentang SeeOS** (Launchpad atau menu
Sistem). Teks lisensi dan ketentuan ikut terpasang di `/usr/share/doc/seeos/`.

## Lisensi

| Bagian | Lisensi |
|---|---|
| Skrip build, konfigurasi, applet SeeOS | [GNU GPL v2 atau yang lebih baru](LICENSE) |
| Wallpaper, skema warna, tema jendela | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.id) |
| Nama & logo SeeOS | © 2026 ptkrisnaanggara, semua hak dilindungi (lihat [ketentuan merek](TERMS.md#6-merek-dagang)) |
| Paket di dalam ISO | Lisensi masing-masing dari Debian (`/usr/share/doc/<paket>/copyright`) |

Applet Launchpad diturunkan dari Application Dashboard KDE karya Eike Hein (GPL-2.0-or-later).

## Syarat & ketentuan, privasi, dan merek dagang

Ringkasnya (versi lengkap: **[TERMS.md](TERMS.md)**):

- **Tanpa jaminan.** SeeOS disediakan apa adanya; pembuat tidak bertanggung jawab atas kehilangan
  data atau kerusakan akibat pemakaian. **Cadangkan data sebelum menginstal.**
- **Privasi.** SeeOS tidak punya telemetri dan tidak mengumpulkan data pribadi. Aplikasi seperti
  Firefox, Discover/Flathub, dan pembaruan Debian terhubung ke server penyedianya masing-masing.
- **Firmware non-free.** ISO menyertakan firmware tertutup dari arsip Debian agar perangkat keras
  langsung berfungsi; pemakaiannya mengikuti lisensi produsen.
- **Merek dagang.** Debian, KDE/Plasma, Firefox, Linux, dan macOS adalah merek pemiliknya
  masing-masing. "Ala macOS" hanya menggambarkan gaya tata letak; tidak ada aset Apple di SeeOS.
- **Versi turunan.** Boleh dibuat sesuai GPL, tetapi pakai nama/logo berbeda atau tandai jelas
  bahwa itu bukan rilis resmi SeeOS.
