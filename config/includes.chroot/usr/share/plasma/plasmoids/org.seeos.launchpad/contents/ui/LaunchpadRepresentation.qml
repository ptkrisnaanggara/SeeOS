/*
    SPDX-FileCopyrightText: 2015 Eike Hein <hein@kde.org>
    SPDX-FileCopyrightText: 2026 SeeOS

    Full-screen launcher in the style of macOS Launchpad: a search field
    at the top and every installed application in one alphabetical grid.
    Based on DashboardRepresentation.qml from the KDE kicker applet.

    SPDX-License-Identifier: GPL-2.0-or-later
*/

import QtQuick

import org.kde.kirigami as Kirigami
import org.kde.plasma.components as PlasmaComponents
import org.kde.plasma.extras as PlasmaExtras
import org.kde.plasma.plasmoid
import org.kde.plasma.private.kicker as Kicker

Kicker.DashboardWindow {
    id: root

    property int iconSize: Kirigami.Units.iconSizes.huge
    property int cellSize: iconSize + (2 * Kirigami.Units.iconSizes.sizeForLabels)
        + (2 * Kirigami.Units.smallSpacing)
        + (2 * Math.max(highlightItemSvg.margins.top + highlightItemSvg.margins.bottom,
                        highlightItemSvg.margins.left + highlightItemSvg.margins.right))
        + Kirigami.Units.gridUnit
    // macOS Launchpad shows 7 columns; use fewer on narrow screens.
    property int columns: Math.max(3, Math.min(7, Math.floor((width * 0.8) / cellSize)))
    property bool searching: searchField.text !== ""

    keyEventProxy: searchField
    backgroundColor: Qt.rgba(0.03, 0.04, 0.10, 0.72)

    onKeyEscapePressed: {
        if (searching) {
            searchField.clear();
        } else {
            root.toggle();
        }
    }

    onVisibleChanged: {
        reset();
        if (visible) {
            searchField.forceActiveFocus();
        }
    }

    function allAppsModel() {
        for (let i = 0; i < rootModel.count; ++i) {
            const model = rootModel.modelForRow(i);
            if (model && model.description === "KICKER_ALL_MODEL") {
                return model;
            }
        }
        return rootModel.count > 0 ? rootModel.modelForRow(0) : null;
    }

    function reset() {
        searchField.clear();
        appsGrid.model = allAppsModel();
        appsGrid.currentIndex = -1;
        appsGrid.flickableItem.contentY = 0;
    }

    mainItem: MouseArea {
        id: rootItem

        anchors.fill: parent
        acceptedButtons: Qt.LeftButton | Qt.RightButton

        LayoutMirroring.enabled: Qt.application.layoutDirection === Qt.RightToLeft
        LayoutMirroring.childrenInherit: true

        Connections {
            target: kicker

            function onReset() {
                if (!root.searching) {
                    appsGrid.model = root.allAppsModel();
                }
            }

            function onDragSourceChanged() {
                if (!kicker.dragSource) {
                    rootModel.refresh();
                }
            }
        }

        Connections {
            target: Plasmoid
            function onUserConfiguringChanged() {
                if (Plasmoid.userConfiguring) {
                    root.hide();
                }
            }
        }

        PlasmaExtras.Menu {
            id: contextMenu

            PlasmaExtras.MenuItem {
                action: Plasmoid.internalAction("configure")
            }
        }

        // Search field, centered at the top like macOS Launchpad.
        PlasmaExtras.SearchField {
            id: searchField

            anchors {
                top: parent.top
                topMargin: Kirigami.Units.gridUnit * 3
                horizontalCenter: parent.horizontalCenter
            }

            width: Kirigami.Units.gridUnit * 16
            horizontalAlignment: Text.AlignHCenter

            function clear() {
                text = "";
            }

            onTextChanged: runnerModel.query = text

            Keys.onPressed: event => {
                if (event.key === Qt.Key_Down || event.key === Qt.Key_Tab) {
                    event.accepted = true;
                    if (root.searching) {
                        runnerGrid.tryActivate(0, 0);
                    } else {
                        appsGrid.tryActivate(0, 0);
                    }
                } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
                    event.accepted = true;
                    if (root.searching && runnerGrid.count > 0) {
                        const grid = runnerGrid.subGridAt(0);
                        if (grid && grid.count > 0) {
                            grid.model.trigger(0, "", null);
                            root.toggle();
                        }
                    }
                }
            }
        }

        Item {
            id: gridArea

            anchors {
                top: searchField.bottom
                topMargin: Kirigami.Units.gridUnit * 2
                bottom: parent.bottom
                bottomMargin: Kirigami.Units.gridUnit * 6   // keep clear of the dock
                horizontalCenter: parent.horizontalCenter
            }

            width: root.columns * root.cellSize

            ItemGridView {
                id: appsGrid

                anchors.fill: parent

                visible: opacity > 0
                opacity: root.searching ? 0 : 1
                Behavior on opacity { NumberAnimation { duration: Kirigami.Units.shortDuration } }

                cellWidth: root.cellSize
                cellHeight: root.cellSize
                iconSize: root.iconSize
                dragEnabled: false

                onKeyNavUp: searchField.forceActiveFocus()
            }

            ItemMultiGridView {
                id: runnerGrid

                anchors {
                    top: parent.top
                    left: parent.left
                    right: parent.right
                }
                height: Math.min(implicitHeight, parent.height)

                visible: opacity > 0
                opacity: root.searching ? 1 : 0
                Behavior on opacity { NumberAnimation { duration: Kirigami.Units.shortDuration } }

                model: runnerModel
                grabFocus: false

                onKeyNavUp: searchField.forceActiveFocus()
            }
        }

        onPressed: mouse => {
            if (mouse.button === Qt.RightButton) {
                contextMenu.open(mouse.x, mouse.y);
            }
        }

        // Clicking the empty background closes Launchpad, as on macOS.
        onClicked: mouse => {
            if (mouse.button === Qt.LeftButton) {
                root.toggle();
            }
        }
    }

    Component.onCompleted: {
        rootModel.refresh();
    }
}
