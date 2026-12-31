{ theme }:
''
  Item {
    id: statusIsland

    property var wifiDevice: Networking.devices.values.find(
      function(device) {
        return device.type == DeviceType.Wifi;
      }
    ) || null

    property var connectedWifi: wifiDevice
      ? wifiDevice.networks.values.find(
        function(network) {
          return network.state == ConnectionState.Connected;
        }
      ) || null
      :null

    property bool wifiConnected: wifiDevice !== null
      && wifiDevice.connected

    property var defaultSink: Pipewire.defaultAudioSink

    property bool audioReady: defaultSink !== null
      && defaultSink.ready
      && defaultSink.audio !== null

    property int volumePercent: audioReady
      ? Math.round(defaultSink.audio.volume * 100)
      : 0

    property bool muted: audioReady
      ? defaultSink.audio.muted
      : true

    property string volumeGlyph: !audioReady || muted
      ? "\uF026"
      : (volumePercent < 35 ? "\uF027" : "\uF028")

    property bool hasBattery: UPower.devices.values.some(
      function(device) {
        return device.isLaptopBattery;
      }
    )

    property int batteryPercent: UPower.displayDevice.ready
      ? Math.round(UPower.displayDevice.percentage * 100)
      : 0

    property string batteryGlyph:
      batteryPercent >= 90 ? "\uF240" :
      batteryPercent >= 70 ? "\uF241" :
      batteryPercent >= 40 ? "\uF242" :
      batteryPercent >= 15 ? "\uF243" :
      "\uF244"

    property bool hovered: hoverArea.containsMouse

    anchors {
      right: parent.right
      rightMargin: 18
      verticalCenter: parent.verticalCenter
    }

    width: statusIcons.implicitWidth + 26
    height: 28

    Behavior on width {
      NumberAnimation {
        duration: 160
        easing.type: Easing.OutCubic
      }
    }

    Rectangle {
      anchors.fill: parent

      color: "${theme.colors.panel}"
      opacity: ${toString theme.panels.opacity}

      radius: ${toString theme.panels.rounding}

      border.width: ${toString theme.panels.borderSize}
      border.color: "${theme.colors.border}"
    }

    PwObjectTracker {
      objects: [statusIsland.defaultSink]
    }

    Row {
      id: statusIcons

      anchors.centerIn: parent

      spacing: 9

      Text {
        text: "\uF1EB"

        color: statusIsland.wifiConnected
          ? "${theme.colors.primary}"
          : "${theme.colors.secondary}"

        font.family: "Iosevka Term Slab Nerd Font"
        font.pixelSize: 14
      }

      Text {
        visible: statusIsland.hovered

        text: statusIsland.connectedWifi !== null
          ? statusIsland.connectedWifi.name
          : (statusIsland.wifiConnected ? "Connected" : "Offline")

        color: "${theme.colors.secondary}"

        font.family: "Iosevka Term Slab Nerd Font"
        font.pixelSize: 11
      }

      Text {
        text: statusIsland.volumeGlyph

        color: statusIsland.muted
          ? "${theme.colors.secondary}"
          : "${theme.colors.primary}"

        font.family: "Iosevka Term Slab Nerd Font"
        font.pixelSize: 15
      }

      Text {
        visible: statusIsland.hovered

        text: statusIsland.audioReady
          ? statusIsland.volumePercent + "%"
          : "--"

        color: "${theme.colors.secondary}"

        font.family: "Ioseevka Term Slab Nerd Font"
        font.pixelSize: 11
      }

      Text {
        visible: statusIsland.hasBattery

        text: statusIsland.batteryGlyph

        color: "${theme.colors.primary}"

        font.family: "Iosevka Term Slab Nerd Font"
        font.pixelSize: 15
      }

      Text {
        visible: statusIsland.hovered
          && statusIsland.hasBattery

        text: statusIsland.batteryPercent + "%"

        color: "${theme.colors.secondary}"

        font.family: "Iosevka Term Slab Nerd Font"
        font.pixelSize: 11
      }

      Text {
        id: notificationBell

        visible: notificationHistory.count > 0
          || notificationServer.doNotDisturb

        text: notificationServer.doNotDisturb
          ? "\uF1F7"
          : "\uF0F3"

        color: notificationServer.doNotDisturb
          ? "${theme.colors.secondary}"
          : "${theme.colors.primary}"

        font.family: "Iosevka Term Slab Nerd Font"
        font.pixelSize: 15

        MouseArea {
          anchors.fill: parent
          anchors.margins: -5

          cursorShape: Qt.PointHandCursor

          onClicked: {
            notificationHistoryWindow.visible = 
              !notificationHistoryWindow.visible;
          }
        }
      }

      Text {
        visible: Bluetooth.devices.values.length > 0

        text: "\uF293"

        color: "${theme.colors.primary}"

        font.family: "Iosevka Term Slab Nerd Font"
        font.pixelSize: 15
      }
    }

    MouseArea {
      id: hoverArea

      anchors.fill: parent

      hoverEnabled: true;
      acceptedButtons: Qt.NoButton
    }
  }
''
