Rilis pertama **SeeOS 1.0 "Aurora"**: Debian 13 "trixie" + KDE Plasma 6, dengan tampilan ala macOS.

![Desktop SeeOS](https://raw.githubusercontent.com/ptkrisnaanggara/SeeOS/main/docs/screenshots/01-desktop.jpg)

### Isi
- Menu bar global di atas, dock mengambang di bawah, Launchpad berisi semua aplikasi
- Tombol jendela merah/kuning/hijau di kiri (tema Aurorae *SeeOS*)
- Skema warna gelap SeeOS, logo & wallpaper SeeOS, installer Calamares bertema gelap
- Firefox ESR, Dolphin, Konsole, Kate, Okular, Gwenview, Discover + Flathub, fastfetch berlogo SeeOS
- Firmware Wi-Fi/GPU/audio, PipeWire, Bluetooth; boot BIOS & UEFI
- Sesi live: user `seeos` tanpa password, bahasa Indonesia, zona waktu Asia/Jakarta

### Unduh
ISO berukuran ±2,3 GiB, jadi dipecah menjadi 2 bagian karena batas aset GitHub 2 GiB. Unduh kedua bagian, lalu gabungkan:

```bash
cat seeos-1.0-amd64.hybrid.iso.part-* > seeos-1.0-amd64.hybrid.iso
sha256sum -c seeos-1.0-amd64.hybrid.iso.sha256
```

Di Windows (Command Prompt):
```
copy /b seeos-1.0-amd64.hybrid.iso.part-00 + seeos-1.0-amd64.hybrid.iso.part-01 seeos-1.0-amd64.hybrid.iso
```

Lalu tulis ke USB dengan Ventoy, balenaEtcher, atau `dd`, atau coba di VirtualBox/QEMU.
