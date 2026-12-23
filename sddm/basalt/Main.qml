import QtQuick 2.15
import QtQuick.Controls 2.15
import SddmComponents 2.0

Rectangle {
    id: root
    width: 1920
    height: 1080
    color: "#FAFAF8"

    property int sessionIndex: sessionModel.lastIndex

    Image {
        anchors.fill: parent
        source: "background.jpg"
        fillMode: Image.PreserveAspectCrop
    }

    Rectangle {
        anchors.centerIn: parent
        width: 380
        height: 460
        radius: 18
        color: "#FFFFFF"
        border.color: "#E5E0D8"
        border.width: 1

        Column {
            anchors.centerIn: parent
            spacing: 16
            width: 300

            Image {
                anchors.horizontalCenter: parent.horizontalCenter
                source: "logo.png"
                width: 96
                height: 96
                fillMode: Image.PreserveAspectFit
            }

            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Basalt Linux"
                font.pixelSize: 26
                font.bold: true
                color: "#222222"
            }

            TextField {
                id: userField
                width: parent.width
                placeholderText: "Username"
                text: userModel.lastUser
                font.pixelSize: 15
            }

            TextField {
                id: passwordField
                width: parent.width
                placeholderText: "Password"
                echoMode: TextInput.Password
                font.pixelSize: 15
                onAccepted: loginButton.clicked()
            }

            Button {
                id: loginButton
                width: parent.width
                height: 42
                text: "Log In"
                font.pixelSize: 15
                onClicked: sddm.login(userField.text, passwordField.text, root.sessionIndex)
                background: Rectangle {
                    radius: 10
                    color: loginButton.down ? "#E04E00" : "#FF5A00"
                }
                contentItem: Text {
                    text: loginButton.text
                    color: "#FFFFFF"
                    font: loginButton.font
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                }
            }

            Text {
                id: errorText
                anchors.horizontalCenter: parent.horizontalCenter
                color: "#C62828"
                font.pixelSize: 13
                visible: text.length > 0
            }
        }
    }

    Row {
        anchors.bottom: parent.bottom
        anchors.right: parent.right
        anchors.margins: 24
        spacing: 12

        Button {
            text: "Restart"
            visible: sddm.canReboot
            onClicked: sddm.reboot()
        }
        Button {
            text: "Shut Down"
            visible: sddm.canPowerOff
            onClicked: sddm.powerOff()
        }
    }

    Connections {
        target: sddm
        function onLoginFailed() {
            errorText.text = "Login failed"
            passwordField.text = ""
            passwordField.forceActiveFocus()
        }
    }

    Component.onCompleted: passwordField.forceActiveFocus()
}
