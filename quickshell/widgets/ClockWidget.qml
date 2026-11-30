pragma ComponentBehavior: Bound
import qs.services
import QtQuick

Rectangle {
    id: root
    property bool expanded: false
    signal clicked()
    implicitWidth: text.implicitWidth + Theme.padding * 2
    implicitHeight: Theme.pillHeight
    radius: height / 2
    color: mouse.containsMouse || expanded ? Theme.blue : Theme.background
    border.width: 1
    border.color: Theme.gold

    Text {
        id: text
        anchors.centerIn: parent
        text: Time.time
        color: Theme.gold
        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontSize
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}
