{ theme }:
''
  NotificationServer {
    id: notificationServer

    keepOnReload: false
    bodySupported: true
    bodyMarkupSupported: false

    onNotification: notification => {
      notification.tracked = true;

      notificationHistory.insert(0, {
        appName: notification.appName !== ""
          ? notification.appName
          : "System",

        summary: notification.summary !== ""
          ? notification.summary
          : "Notification",

        body: notification.body,

        urgency: notification.urgency,

        timestamp: Qt.formatDateTime(new Date(), "HH:mm")
      });

      if (notificationHistory.count > 50) {
        notificationHistory.remove(
          notificationHistory.count - 1
        );
      }
    }
  }

  ListModel {
    id: notificationHistory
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

    visible: notificationServer.trackedNotifications.values.length > 0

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
