# Wird for Aphrodite

This package embeds the Wird reading UI in Aphrodite's desktop-widget canvas.
Aphrodite handles widget placement and card chrome; Wird's Qt QML modules and
daemon are installed by the Wird project.

## Install

From the Wird repository:

```sh
make install
make -C "$HOME/.config/quickshell/Aphrodite" install \
  WIDGET="$PWD/aphrodite-widgets/wird"
```

Wird installs its QML modules under `~/opt/wird/lib/qt6/qml` and its daemon
under `~/opt/wird/libexec/wird/wird-daemon` by default. Aphrodite's Quickshell
process needs those paths in its environment:

```sh
QML_IMPORT_PATH="$HOME/opt/wird/lib/qt6/qml${QML_IMPORT_PATH:+:$QML_IMPORT_PATH}" \
WIRD_DAEMON_PATH="$HOME/opt/wird/libexec/wird/wird-daemon" \
qs -c Aphrodite
```

If Wird was installed with a different `PREFIX`, update both paths to match.
The widget starts the client only after it is enabled in Aphrodite's Background
Widgets settings.
