.PHONY: iso clean lint test-vm

iso:            ## Build ISO lewat Docker
	./build.sh

clean:          ## Hapus hasil build
	rm -rf out/
	-docker volume rm seeos-apt-cache

lint:           ## Cek skrip shell & file konfigurasi
	shellcheck -s sh -e SC1091 auto/* config/hooks/normal/*.hook.*
	shellcheck build.sh docker/entrypoint.sh config/includes.chroot/usr/bin/*
	python3 -m json.tool config/includes.chroot/usr/share/plasma/look-and-feel/org.seeos.desktop/metadata.json >/dev/null
	python3 -m json.tool config/includes.chroot/usr/share/wallpapers/SeeOS/metadata.json >/dev/null
	python3 -m json.tool config/includes.chroot/usr/share/plasma/plasmoids/org.seeos.launchpad/metadata.json >/dev/null
	node --check config/includes.chroot/usr/share/plasma/look-and-feel/org.seeos.desktop/contents/layouts/org.kde.plasma.desktop-layout.js

test-vm:        ## Jalankan ISO di QEMU (UEFI)
	qemu-system-x86_64 -enable-kvm -m 4096 -smp 2 \
		-bios /usr/share/ovmf/OVMF.fd \
		-cdrom $$(ls -t out/*.iso | head -1) -vga virtio
