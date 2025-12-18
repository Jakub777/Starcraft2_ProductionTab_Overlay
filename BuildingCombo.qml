import QtQuick
import QtQuick.Controls.Fusion
// import QtQuick.Controls.Universal

Item {
    id: root
    width: 30
    height: 300

    property int bar_value: 0
    property int lasting_time: 3 * 1000

    readonly property int fps: 60
    readonly property int frametime: 1 / fps * 1000
    // interval co 1 pixel paska, ale nie mniej niz 60fps
    readonly property int timer_interval: ( lasting_time / bar.width) > frametime ? ( lasting_time / bar.width) : frametime

    property date last_start_date: new Date(0)
    property date ongoing_start_date: new Date(0)

    property var date_container: []
    property int container_size: 0

    property int debugCounter: 0

    ProgressBar {
        id: bar
        value: root.bar_value
        from: 0
        to: root.lasting_time
        width: root.width
        height: 30
        anchors.top : parent.top

    }

    Timer {
        id: timer
        interval: root.timer_interval
        running: false
        repeat: true
        onTriggered: {
            var now = new Date()
            var elapsed = now - root.ongoing_start_date

            // we are in loop
            if (elapsed < root.lasting_time) {
                // console.log(
                //             ', START time: ' + root.ongoing_start_date.toString() +
                //             ', ELAPed('+ root.debugCounter.toString() + '): ' + elapsed.toString() +
                //             ', VARv: ' + root.bar_value.toString() +
                //             ' -'
                //             )
                root.bar_value += interval
            }
            // do we leave loop, or go for next element
            else {
                container_size--
                if (container_size > 0){
                    startNext()
                }
                else
                {
                    end()
                }
            }
        }
        function startNext() {
            var now = new Date()
            root.last_start_date = date_container.shift()
            root.ongoing_start_date = last_start_date

            root.bar_value = (now.getTime() - last_start_date.getTime() )
            root.debugCounter++
            return 0
        }
        function end() {
            timer.running = false
            root.bar_value = 0
        }
    }
    Rectangle {
        id: red
        color: "red"
        width: parent.width
        height: 5
        anchors.centerIn: parent
    }
    Rectangle {
        id: blue
        color: 'blue'
        width: parent.width
        height: 5
        anchors.top : red.bottom
    }
    Rectangle {
        id: green
        color: 'green'
        width: parent.width
        height: 5
        anchors.top : blue.bottom
    }
    Rectangle {
        id: white
        color: 'white'
        width: parent.width
        height: 60
        anchors.top : green.bottom
        Column {
            spacing: 5
            Text {
                id: counter_text
                text: qsTr("count: " + container_size.toString() )
            }
        }
    }
    Button{
        id: debug_button
        width: parent.width
        height: 20
        anchors.top : white.bottom
        text: "new"
        onPressed: {
            timer.running = true
            root.last_start_date = new Date()
            if (container_size == 0)
                ongoing_start_date = last_start_date

            if (container_size > 0)
                root.date_container.push( last_start_date )

            root.container_size++
            // debug logs
            console.log('timer interval: ' + root.timer_interval.toString())
        }
    }
}
