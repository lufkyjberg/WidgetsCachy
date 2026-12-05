#!/usr/bin/env bash
# Вызывается снаружи D-Bus; внутри запускает два процесса в тестовой сессии.
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
# shellcheck disable=SC2016
exec dbus-run-session -- bash -c '
    set -eu
    export WIDGETS_LIVE_NOTIFICATIONS=1
    quickshell -p "$PWD/notifications.qml" &
    panel=$!
    trap "kill $panel 2>/dev/null || true" EXIT
    gdbus wait --session --timeout 8 org.freedesktop.Notifications
    notify-send --app-name="Демо" "Тест D-Bus" "Это уведомление пришло через notify-send."
    wait "$panel"
'
