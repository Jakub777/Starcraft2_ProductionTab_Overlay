import QtQuick
import QtQuick.Controls.Fusion

Window {
    id: root
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")
    property int counter: 1

    Row{
        id: buttons_row
        spacing: 20
        Button {
            text: '+'
            onPressed: root.counter += 1
        }
        Button {
            text: '-'
            onPressed: (root.counter > 0) ? root.counter -= 1 : root.counter =0;
        }
    }

    Row{
        topPadding: 10
        anchors.top: buttons_row.bottom
        spacing: 10

        Repeater {
            model: root.counter
            BuildingCombo {

            }
        }
    }
}
