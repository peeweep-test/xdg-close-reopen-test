import QtQuick
import QtQuick.Controls

QtObject {
    id: controller

    property Window activeWindow: null
    property int reopenDelayMs: 2000

    function openWindow() {
        if (activeWindow)
            return;
        activeWindow = windowComponent.createObject(controller);
        if (activeWindow)
            activeWindow.visible = true;
    }

    property Component windowComponent: Component {
        Window {
            id: win
            visible: true
            width: 420
            height: 280
            // Mapped straight into the maximized state on every reopen, so the
            // compositor has no saved normal geometry to restore on move.
            visibility: Window.Maximized
            title: qsTr("xdg close/reopen test")

            onClosing: {
                controller.activeWindow = null;
                // Destroy after the closing handler returns; destroying the
                // window from inside it can abort the pending close.
                Qt.callLater(win.destroy);
                controller.reopenTimer.restart();
            }

            Button {
                anchors.centerIn: parent
                text: qsTr("关闭窗口（2 秒后自动重开）")
                onClicked: win.close()
            }
        }
    }

    property Timer reopenTimer: Timer {
        interval: controller.reopenDelayMs
        repeat: false
        onTriggered: controller.openWindow()
    }

    Component.onCompleted: openWindow()
}
