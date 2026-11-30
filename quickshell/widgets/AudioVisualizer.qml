pragma ComponentBehavior: Bound
import qs.services
import Quickshell.Services.Pipewire
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: root
    property bool expanded: false
    signal clicked()
    implicitWidth: 180
    implicitHeight: Theme.pillHeight
    radius: height / 2
    color: mouse.containsMouse || expanded ? Theme.blue : Theme.background
    Accessible.role: Accessible.Button
    Accessible.name: "Audio controls"
    Accessible.onPressAction: root.clicked()
    activeFocusOnTab: true
    Keys.onSpacePressed: root.clicked()
    Keys.onReturnPressed: root.clicked()
    border.width: activeFocus ? 1 : 0
    border.color: Theme.gold

    palette.highlight: Theme.gold
    palette.windowText: Theme.gold
    palette.midlight: Theme.foreground

    Row {
        anchors.centerIn: parent
        height: 22
        spacing: 3
        Repeater {
            model: 24
            Rectangle {
                required property int index
                width: 3
                height: 2 + (AudioService.sink && AudioService.sink.audio
                    && !AudioService.sink.audio.muted ? (AudioService.levels[index] || 0) * 20 : 0)
                anchors.verticalCenter: parent.verticalCenter
                radius: 1.5
                color: Theme.gold
                Behavior on height { NumberAnimation { duration: 33 } }
            }
        }
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }

    Rectangle {
        id: volumeSlider
        anchors.fill: parent
        radius: height / 2
        color: Theme.background
        opacity: 1
        visible: opacity > 0

        readonly property double inputVolume: Pipewire.defaultAudioSource.audio.volume
        readonly property double outputVolume: Pipewire.defaultAudioSink.audio.volume
        property double currentVolume: outputVolume

        Behavior on opacity {
            NumberAnimation {
                duration: 200
                easing.type: Easing.InOutQuad
            }
        }

        onInputVolumeChanged: { currentVolume = inputVolume }
        onOutputVolumeChanged: { currentVolume = outputVolume }
        onCurrentVolumeChanged: {
            opacity = 1;
            hideTimer.restart()
        }

        Timer {
            id: hideTimer
            interval: 1500 // Stay visible for 1.5 seconds after the last change
            onTriggered: volumeSlider.opacity = 0
        }

        RowLayout {
            anchors.fill: parent
            spacing: Theme.padding
            Layout.fillWidth: true

            Label {
                text: volumeSlider.currentVolume != volumeSlider.inputVolume ? " \uf028" : " \uf130"
    font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSize
            }

            ProgressBar {
                Layout.fillWidth: true
                implicitHeight: 6
                from: 0
                to: 1
                value: volumeSlider.currentVolume
            }

            Item { implicitWidth: 6 }

        }
    }
}
