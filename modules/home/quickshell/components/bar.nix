{ theme }:
''
  Variants {
    model: Quickshell.screens

    PanelWindow {
      property var modelData
      property var targetMonitor: Hyprland.monitorFor(modelData)

      screen: modelData

      anchors {
        top: true;
        left: true;
        right: true;
      }

      margins.top: 8
      implicitHeight: 42

      color: "transparent"
      surfaceFormat.opaque: false

      exclusionMode: ExclusionMode.Ignore
      aboveWindows: true

      SystemClock {
        id: clock
        precision: SystemClock.Minutes
      }

      Item {
        id: workspaceIsland

        anchors {
          left: parent.left
          leftMargin: 18
          verticalCenter: parent.verticalCenter
        }

        width: workspaceDots.childrenRect.width + 24
        height: 28

        Rectangle {
          anchors.fill: parent

          color: "${theme.colors.panel}"
          opacity: ${toString theme.panels.opacity}

          radius: ${toString theme.panels.rounding}

          border.width: ${toString theme.panels.borderSize}
          border.color: "${theme.colors.border}"
        }

        Row {
          id:workspaceDots

          anchors.centerIn: parent

          spacing: 8

          Repeater {
            model: targetMonitor
              ? Hyprland.workspaces.values.filter(function (workspace) {
                return workspace.monitor !== null
                  && workspace.monitor.name === targetMonitor.name
                  && (workspace.active
                    || workspace.toplevels.values.length > 0);
              })
              : []

            delegate: Item {
              required property var modelData

              property var workspace: modelData

              width: 8
              height: 8

              Rectangle {
                anchors.centerIn: parent

                width: workspace.active ? 7 : 5
                height: width

                radius: width / 2

                color: workspace.active
                  ? Qt.color("${theme.colors.primary}")
                  : Qt.color("${theme.colors.secondary}")
              }

              MouseArea {
                anchors.fill: parent

                cursorShape: Qt.PointingHandCursor

                onClicked: workspace.activate()
              }
            }
          }
        }
      }

      Item {
        id: clockIsland

        visible: targetMonitor !== null && targetMonitor.focused

        anchors {
          horizontalCenter: parent.horizontalCenter
          verticalCenter: parent.verticalCenter
        }

        width: clockText.implicitWidth + 26
        height: 28

        Rectangle {
          anchors.fill: parent

          color: "${theme.colors.panel}"
          opacity: ${toString theme.panels.opacity}
          
          radius: ${toString theme.panels.rounding}

          border.width: ${toString theme.panels.borderSize}
          border.color: "${theme.colors.border}"
        }

        Text {
          id: clockText

          anchors.centerIn: parent

          text: Qt.formatDateTime(clock.date, "HH:mm")

          color: "${theme.colors.primary}"

          font.family: "Iosevka Term Slab Nerd Font"
          font.pixelSize: 13
        }
      }

      Item {
        id: statusIsland

        visible: targetMonitor !== null && targetMonitor.focused

        anchors {
          right: parent.right
          rightMargin: 18
          verticalCenter: parent.verticalCenter
        }

        width: statusIcons.implicitWidth + 26
        height: 28

        Rectangle {
          anchors.fill: parent

          color: "${theme.colors.panel}"
          opacity: ${toString theme.panels.opacity}

          radius: ${toString theme.panels.opacity}

          border.width: ${toString theme.panels.borderSize}
          border.color: "${theme.colors.border}"
        }

        Row {
          id: statusIcons

          anchors.centerIn: parent

          spacing: 11

          Text {
            text: "\uF1EB"
            color: "${theme.colors.primary}"
            font.family: "Iosevka Term Slab Nerd Font"
            font.pixelSize: 15
          }

          Text {
            text: "\uF240"
            color: "${theme.colors.primary}"
            font.family: "Iosevka Term Slab Nerd Font"
            font.pixelSize: 15
          }

          Text {
            visible: Bluetooth.devices.values.length > 0

            text: "\uF293"
            color: "${theme.colors.primary}"
            font.family: "Iosevka Term Slab Nerd Font"
            font.pixelSize: 15
          }
        }
      }
    }
  }
''
