registerShortcut("cheetos-live-terminal", "Open diagnostic terminal", "Ctrl+Alt+T", () => {
    callDBus("org.freedesktop.systemd1", "/org/freedesktop/systemd1",
             "org.freedesktop.systemd1.Manager", "StartUnit",
             "cheetos-live-terminal.service", "replace");
});
