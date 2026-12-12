// Nebula layout: slim top bar (menu / clock / tray) + floating icon dock.
var plasma = getApiVersion(1);

// ── wallpaper on every desktop ──
var desktopsArray = desktopsForActivity(currentActivity());
for (var j = 0; j < desktopsArray.length; j++) {
    desktopsArray[j].wallpaperPlugin = "org.kde.image";
    desktopsArray[j].currentConfigGroup = ["Wallpaper", "org.kde.image", "General"];
    desktopsArray[j].writeConfig("Image", "file:///usr/share/wallpapers/Nebula");
}

// ── top bar ──
var top = new Panel;
top.location = "top";
top.height = 2 * gridUnit;
top.floating = false;
top.addWidget("org.kde.plasma.kickoff");
top.addWidget("org.kde.plasma.appmenu");
top.addWidget("org.kde.plasma.panelspacer");
top.addWidget("org.kde.plasma.digitalclock");
top.addWidget("org.kde.plasma.panelspacer");
top.addWidget("org.kde.plasma.systemtray");
top.addWidget("org.kde.plasma.showdesktop");

// ── floating dock ──
var dock = new Panel;
dock.location = "bottom";
dock.height = Math.round(3.2 * gridUnit);
dock.floating = true;
dock.alignment = "center";
dock.lengthMode = "fit";
dock.hiding = "dodgewindows";
var tasks = dock.addWidget("org.kde.plasma.icontasks");
tasks.currentConfigGroup = ["General"];
tasks.writeConfig("launchers", [
    "applications:org.kde.dolphin.desktop",
    "applications:firefox.desktop",
    "applications:org.kde.konsole.desktop",
    "applications:org.kde.kate.desktop",
    "applications:nebula-welcome.desktop",
    "applications:org.kde.systemsettings.desktop"
]);
tasks.writeConfig("iconSpacing", 2);
