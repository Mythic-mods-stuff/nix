{ theme }:

''
  NotificationServer {
      id: notificationServer

      keepOnReload: false
      bodySupported: true
      bodyMarkupSupported: false

      property bool doNotDisturb: false

      onDoNotDisturbChanged: {
          if (doNotDisturb) {
              const active = trackedNotifications.values.slice();

              active.forEach(function(notification) {
                  notification.dismiss();
              });
          }
      }

      onNotification: notification => {

          notificationHistory.insert(0, {
              appName: notification.appName !== ""
                  ? notification.appName
                  : "System",

              summary: notification.summary !== ""
                  ? notification.summary
                  : "Notification",

              body: notification.body,

              timestamp: Qt.formatDateTime(new Date(), "HH:mm")
          });

          if (notificationHistory.count > 50) {
              notificationHistory.remove(
                  notificationHistory.count - 1
              );
          }

          notification.tracked = !doNotDisturb;
      }
  }


  ListModel {
      id: notificationHistory
  }


  PanelWindow {
      id: notificationHistoryWindow

      anchors {
          right: true
          bottom: true
      }

      margins {
          right: 18
          bottom: 18
      }

      implicitWidth: 360
      implicitHeight: 460

      color: "transparent"

      exclusionMode: ExclusionMode.Ignore
      aboveWindows: true

      visible: false

      Rectangle {
          anchors.fill: parent

          color: "${theme.colors.background}"
          opacity: 0.97

          radius: ${toString theme.panels.rounding}

          border.width: ${toString theme.panels.borderSize}
          border.color: "${theme.colors.border}"

          Column {
              anchors.fill: parent
              anchors.margins: 14

              spacing: 10


              Item {
                  width: parent.width
                  height: 25

                  Text {
                      anchors {
                          left: parent.left
                          verticalCenter: parent.verticalCenter
                      }

                      text: "NOTIFICATIONS"

                      color: "${theme.colors.primary}"

                      font.family: "Iosevka Term Slab Nerd Font"
                      font.pixelSize: 13
                      font.bold: true
                  }

                  Text {
                      anchors {
                          right: parent.right
                          verticalCenter: parent.verticalCenter
                      }

                      text: "×"

                      color: "${theme.colors.secondary}"

                      font.pixelSize: 20

                      MouseArea {
                          anchors.fill: parent
                          anchors.margins: -6

                          cursorShape: Qt.PointingHandCursor

                          onClicked: {
                              notificationHistoryWindow.visible = false;
                          }
                      }
                  }
              }


              Rectangle {
                  width: parent.width
                  height: 32

                  radius: 5

                  color: notificationServer.doNotDisturb
                      ? "${theme.colors.elevated}"
                      : "${theme.colors.panel}"

                  border.width: 1
                  border.color: notificationServer.doNotDisturb
                      ? "${theme.colors.primary}"
                      : "${theme.colors.border}"

                  Text {
                      anchors.centerIn: parent

                      text: notificationServer.doNotDisturb
                          ? "DO NOT DISTURB  ·  ON"
                          : "DO NOT DISTURB  ·  OFF"

                      color: "${theme.colors.primary}"

                      font.family: "Iosevka Term Slab Nerd Font"
                      font.pixelSize: 11
                  }

                  MouseArea {
                      anchors.fill: parent

                      cursorShape: Qt.PointingHandCursor

                      onClicked: {
                          notificationServer.doNotDisturb =
                              !notificationServer.doNotDisturb;
                      }
                  }
              }


              Item {
                  width: parent.width
                  height: 22

                  Text {
                      anchors.right: parent.right

                      text: "CLEAR ALL"

                      color: notificationHistory.count > 0
                          ? "${theme.colors.secondary}"
                          : "#505050"

                      font.family: "Iosevka Term Slab Nerd Font"
                      font.pixelSize: 10

                      MouseArea {
                          anchors.fill: parent
                          anchors.margins: -5

                          enabled: notificationHistory.count > 0

                          cursorShape: Qt.PointingHandCursor

                          onClicked: notificationHistory.clear()
                      }
                  }
              }


              ListView {
                  id: historyList

                  width: parent.width
                  height: parent.height - 99

                  clip: true
                  spacing: 8

                  model: notificationHistory

                  visible: notificationHistory.count > 0

                  delegate: Rectangle {
                      required property string appName
                      required property string summary
                      required property string body
                      required property string timestamp

                      width: historyList.width - 4

                      height: cardContent.implicitHeight + 20

                      radius: 5

                      color: "${theme.colors.elevated}"

                      border.width: 1
                      border.color: "${theme.colors.border}"

                      Column {
                          id: cardContent

                          anchors {
                              fill: parent
                              margins: 10
                          }

                          spacing: 5

                          Item {
                              width: parent.width
                              height: 15

                              Text {
                                  anchors.left: parent.left

                                  width: parent.width - 48

                                  text: appName

                                  color: "${theme.colors.secondary}"

                                  font.family: "Iosevka Term Slab Nerd Font"
                                  font.pixelSize: 10

                                  elide: Text.ElideRight
                              }

                              Text {
                                  anchors.right: parent.right

                                  text: timestamp

                                  color: "${theme.colors.secondary}"

                                  font.family: "Iosevka Term Slab Nerd Font"
                                  font.pixelSize: 10
                              }
                          }

                          Text {
                              width: parent.width

                              text: summary

                              color: "${theme.colors.primary}"

                              font.family: "Iosevka Term Slab Nerd Font"
                              font.pixelSize: 12
                              font.bold: true

                              wrapMode: Text.Wrap
                              textFormat: Text.PlainText
                          }

                          Text {
                              visible: body.length > 0

                              width: parent.width

                              text: body

                              color: "${theme.colors.secondary}"

                              font.family: "Iosevka Term Slab Nerd Font"
                              font.pixelSize: 11

                              wrapMode: Text.Wrap
                              textFormat: Text.PlainText
                          }
                      }
                  }
              }


              Text {
                  visible: notificationHistory.count === 0

                  width: parent.width
                  height: parent.height - 99

                  text: "No notifications"

                  horizontalAlignment: Text.AlignHCenter
                  verticalAlignment: Text.AlignVCenter

                  color: "${theme.colors.secondary}"

                  font.family: "Iosevka Term Slab Nerd Font"
                  font.pixelSize: 12
              }
          }
      }
  }


  PanelWindow {
      id: notificationPopupWindow

      anchors {
          right: true
          bottom: true
      }

      margins {
          right: 18
          bottom: 18
      }

      implicitWidth: 340
      implicitHeight: popupColumn.implicitHeight

      color: "transparent"

      exclusionMode: ExclusionMode.Ignore
      aboveWindows: true

      visible: !notificationServer.doNotDisturb
          && !notificationHistoryWindow.visible
          && notificationServer.trackedNotifications.values.length > 0

      Column {
          id: popupColumn

          width: 340
          spacing: 8

          Repeater {
              model: notificationServer.trackedNotifications

              delegate: Rectangle {
                  required property var modelData

                  property var notification: modelData

                  width: popupColumn.width
                  height: content.implicitHeight + 24

                  color: "${theme.colors.panel}"
                  opacity: ${toString theme.panels.opacity}

                  radius: ${toString theme.panels.rounding}

                  border.width: ${toString theme.panels.borderSize}
                  border.color: "${theme.colors.border}"

                  Column {
                      id: content

                      anchors {
                          fill: parent
                          margins: 12
                      }

                      spacing: 5

                      Text {
                          text: notification.appName

                          color: "${theme.colors.secondary}"

                          font.family: "Iosevka Term Slab Nerd Font"
                          font.pixelSize: 10
                      }

                      Text {
                          text: notification.summary

                          color: "${theme.colors.primary}"

                          font.family: "Iosevka Term Slab Nerd Font"
                          font.pixelSize: 13
                          font.bold: true

                          width: parent.width

                          wrapMode: Text.Wrap
                          textFormat: Text.PlainText
                      }

                      Text {
                          visible: notification.body.length > 0

                          text: notification.body

                          color: "${theme.colors.secondary}"

                          font.family: "Iosevka Term Slab Nerd Font"
                          font.pixelSize: 11

                          width: parent.width

                          wrapMode: Text.Wrap
                          textFormat: Text.PlainText

                          maximumLineCount: 3
                          elide: Text.ElideRight
                      }
                  }

                  Timer {
                      interval: notification.expireTimeout > 0
                          ? notification.expireTimeout * 1000
                          : 5000

                      running: true
                      repeat: false

                      onTriggered: notification.expire()
                  }
              }
          }
      }
  }
''
