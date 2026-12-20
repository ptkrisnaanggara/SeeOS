// Tata letak awal desktop SeeOS, gaya macOS (dijalankan Plasma saat login pertama):
//   - menu bar tipis di atas: logo SeeOS (menu), menu aplikasi global, tray, jam
//   - dock mengambang di bawah tengah: peluncur ala Launchpad, aplikasi, tong sampah
//     (tong sampah berupa launcher biasa agar ikonnya sebesar ikon lain)

function setOpt(obj, key, value) {
    try { obj[key] = value; } catch (e) { print("SeeOS layout: " + key + " tidak didukung"); }
}

// ---- Wallpaper untuk semua desktop ----
var allDesktops = desktops();
for (var i = 0; i < allDesktops.length; i++) {
    var d = allDesktops[i];
    d.wallpaperPlugin = "org.kde.image";
    d.currentConfigGroup = ["Wallpaper", "org.kde.image", "General"];
    d.writeConfig("Image", "file:///usr/share/wallpapers/SeeOS/");
}

// ===================== Menu bar (atas) =====================
var menubar = new Panel;
menubar.location = "top";
menubar.height = Math.round(gridUnit * 1.6);
setOpt(menubar, "floating", false);
setOpt(menubar, "lengthMode", "fill");

var menu = menubar.addWidget("org.kde.plasma.kickoff");
menu.currentConfigGroup = ["General"];
menu.writeConfig("icon", "seeos-logo");

// Menu aplikasi global (File, Edit, ...) seperti macOS
menubar.addWidget("org.kde.plasma.appmenu");

menubar.addWidget("org.kde.plasma.panelspacer");

// Input method untuk bahasa yang membutuhkannya (sama seperti layout Breeze)
var imeLangs = ["as", "bn", "bo", "brx", "doi", "gu", "hi", "ja", "kn", "ko",
                "kok", "ks", "lep", "mai", "ml", "mni", "mr", "ne", "or", "pa",
                "sa", "sat", "sd", "si", "ta", "te", "th", "ur", "vi", "zh_CN", "zh_TW"];
if (imeLangs.indexOf(languageId) != -1) {
    menubar.addWidget("org.kde.plasma.kimpanel");
}

menubar.addWidget("org.kde.plasma.systemtray");

var clock = menubar.addWidget("org.kde.plasma.digitalclock");
clock.currentConfigGroup = ["Appearance"];
clock.writeConfig("showDate", true);
clock.writeConfig("dateDisplayFormat", "BesideTime");
clock.writeConfig("dateFormat", "custom");
clock.writeConfig("customDateFormat", "ddd d MMM");

// ===================== Dock (bawah) =====================
var dock = new Panel;
dock.location = "bottom";
dock.height = 2 * Math.ceil(gridUnit * 3.4 / 2);
setOpt(dock, "floating", true);
setOpt(dock, "lengthMode", "fit");
setOpt(dock, "alignment", "center");

// Launchpad: semua aplikasi dalam satu grid layar penuh (applet org.seeos.launchpad)
var launchpad = dock.addWidget("org.seeos.launchpad");
launchpad.currentConfigGroup = ["General"];
launchpad.writeConfig("icon", "seeos-launchpad");

var tasks = dock.addWidget("org.kde.plasma.icontasks");
tasks.currentConfigGroup = ["General"];
tasks.writeConfig("launchers", [
    "applications:org.kde.dolphin.desktop",
    "applications:firefox-esr.desktop",
    "applications:org.kde.konsole.desktop",
    "applications:org.kde.kate.desktop",
    "applications:org.kde.discover.desktop",
    "applications:systemsettings.desktop",
    "applications:seeos-trash.desktop"
]);
tasks.writeConfig("iconSpacing", 2);
tasks.writeConfig("maxStripes", 1);
