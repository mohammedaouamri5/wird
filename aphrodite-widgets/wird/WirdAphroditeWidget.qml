import QtQuick
import qs.modules.common.widgets
import qs.modules.common.widgets.widgetCanvas
import qs.modules.ii.background.widgets
import WirdClient
import WirdUI as WirdUI

AbstractBackgroundWidget {
    id: root

    configEntryName: "wird"
    hoverEnabled: true

    implicitWidth: 420
    implicitHeight: 760

    WirdClient {
        id: client

        Component.onCompleted: start()
    }

    WidgetCard {
        anchors.fill: parent
        widget: root
    }

    WirdUI.WirdWidget {
        anchors.fill: parent

        store: client.progress
        settings: client.settings
        quran: client.quran
        reminder: client.reminder
        backendClient: client

        connected: client.connected
        loading: client.loading
        error: client.error

        resourcePrefix: "qrc:/qt/qml/WirdUI"
    }
}
