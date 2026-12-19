import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import qs.Ui

Item {
    id: root

    property bool opened: true

    readonly property var rawData: [
        {country: "Burundi", region: "Sub-Saharan Africa", income: "Low Income", csr: 180, ecsc: 2.1, oph: 1.2},
        {country: "Guinea-Bissau", region: "Sub-Saharan Africa", income: "Low Income", csr: 210, ecsc: 3.8, oph: 1.5},
        {country: "Ethiopia", region: "Sub-Saharan Africa", income: "Low Income", csr: 420, ecsc: 12.0, oph: 1.8},
        {country: "Kenya", region: "Sub-Saharan Africa", income: "Lower-Middle Income", csr: 480, ecsc: 24.5, oph: 2.9},
        {country: "Nigeria", region: "Sub-Saharan Africa", income: "Lower-Middle Income", csr: 330, ecsc: 18.0, oph: 2.5},
        {country: "Pakistan", region: "South Asia", income: "Lower-Middle Income", csr: 1400, ecsc: 35.0, oph: 11.0},
        {country: "India", region: "South Asia", income: "Lower-Middle Income", csr: 5800, ecsc: 51.0, oph: 15.0},
        {country: "Nepal", region: "South Asia", income: "Lower-Middle Income", csr: 3500, ecsc: 46.0, oph: 10.5},
        {country: "Brazil", region: "Latin America", income: "Upper-Middle Income", csr: 3165, ecsc: 56.0, oph: 48.0},
        {country: "Mexico", region: "Latin America", income: "Upper-Middle Income", csr: 1475, ecsc: 44.0, oph: 32.0},
        {country: "China", region: "East Asia", income: "Upper-Middle Income", csr: 3200, ecsc: 52.0, oph: 31.0},
        {country: "Hungary", region: "Europe", income: "High Income", csr: 6500, ecsc: 70.3, oph: 68.0},
        {country: "Germany", region: "Europe", income: "High Income", csr: 8500, ecsc: 72.0, oph: 94.0},
        {country: "United States", region: "North America", income: "High Income", csr: 6353, ecsc: 74.0, oph: 56.0},
        {country: "Qatar", region: "Middle East", income: "High Income", csr: 7200, ecsc: 77.7, oph: 60.0},
        {country: "Japan", region: "East Asia", income: "High Income", csr: 10198, ecsc: 76.0, oph: 115.0}
    ]

    property string selectedIncome: "All Income Groups"

    readonly property var filteredData: {
        if (selectedIncome === "All Income Groups") return rawData;
        return rawData.filter(d => d.income === selectedIncome);
    }

    function avgCsr(list) {
        if (!list.length) return 0;
        let sum = 0;
        for (let i = 0; i < list.length; i++) sum += list[i].csr;
        return Math.round(sum / list.length);
    }

    function avgEcsc(list) {
        if (!list.length) return "0.0";
        let sum = 0;
        for (let i = 0; i < list.length; i++) sum += list[i].ecsc;
        return (sum / list.length).toFixed(1);
    }

    function incomeColor(income) {
        switch (income) {
            case "Low Income": return "#ef4444";
            case "Lower-Middle Income": return "#f97316";
            case "Upper-Middle Income": return "#3b82f6";
            case "High Income": return "#22c55e";
            default: return "#9ca3af";
        }
    }

    OverlayWindow {
        id: overlay
        shown: root.opened
        WlrLayershell.namespace: "omarchy-cataract"

        Rectangle {
            anchors.fill: parent
            color: "#80000000"

            MouseArea {
                anchors.fill: parent
                onClicked: root.opened = false
            }

            Rectangle {
                id: card
                width: 440
                height: 540
                radius: 12
                color: "#111827"
                border.color: "#374151"
                border.width: 1
                anchors.centerIn: parent

                // Prevent clicks inside the card from closing the overlay
                MouseArea {
                    anchors.fill: parent
                    onClicked: {}
                }

                Keys.onEscapePressed: root.opened = false
                focus: true

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 16
                    spacing: 12

                    RowLayout {
                        Layout.fillWidth: true
                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 2
                            Text {
                                text: "Global Cataract Backlog"
                                color: "#f9fafb"
                                font.pixelSize: 18
                                font.bold: true
                            }
                            Text {
                                text: "CSR (/M/yr) vs. Effective Coverage (eCSC %)"
                                color: "#9ca3af"
                                font.pixelSize: 12
                            }
                        }
                        Button {
                            text: "✕"
                            onClicked: root.opened = false
                        }
                    }

                    ComboBox {
                        id: incomeFilter
                        Layout.fillWidth: true
                        model: [
                            "All Income Groups",
                            "Low Income",
                            "Lower-Middle Income",
                            "Upper-Middle Income",
                            "High Income"
                        ]
                        onCurrentTextChanged: root.selectedIncome = currentText
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 8

                        Rectangle {
                            Layout.fillWidth: true
                            height: 52
                            radius: 8
                            color: "#1f2937"
                            Column {
                                anchors.centerIn: parent
                                Text {
                                    text: root.filteredData.length
                                    color: "#f9fafb"
                                    font.pixelSize: 16
                                    font.bold: true
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                                Text {
                                    text: "Countries"
                                    color: "#9ca3af"
                                    font.pixelSize: 10
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                            }
                        }

                        Rectangle {
                            Layout.fillWidth: true
                            height: 52
                            radius: 8
                            color: "#1f2937"
                            Column {
                                anchors.centerIn: parent
                                Text {
                                    text: root.avgCsr(root.filteredData).toLocaleString()
                                    color: "#f9fafb"
                                    font.pixelSize: 16
                                    font.bold: true
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                                Text {
                                    text: "Avg CSR / M"
                                    color: "#9ca3af"
                                    font.pixelSize: 10
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                            }
                        }

                        Rectangle {
                            Layout.fillWidth: true
                            height: 52
                            radius: 8
                            color: "#1f2937"
                            Column {
                                anchors.centerIn: parent
                                Text {
                                    text: root.avgEcsc(root.filteredData) + "%"
                                    color: "#22c55e"
                                    font.pixelSize: 16
                                    font.bold: true
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                                Text {
                                    text: "Avg eCSC"
                                    color: "#9ca3af"
                                    font.pixelSize: 10
                                    anchors.horizontalCenter: parent.horizontalCenter
                                }
                            }
                        }
                    }

                    ListView {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        clip: true
                        spacing: 8
                        model: root.filteredData

                        delegate: Rectangle {
                            width: ListView.view.width
                            height: 62
                            radius: 8
                            color: "#1f2937"

                            ColumnLayout {
                                anchors.fill: parent
                                anchors.margins: 10
                                spacing: 4

                                RowLayout {
                                    Layout.fillWidth: true
                                    Rectangle {
                                        width: 8
                                        height: 8
                                        radius: 4
                                        color: root.incomeColor(modelData.income)
                                    }
                                    Text {
                                        text: modelData.country
                                        color: "#f9fafb"
                                        font.pixelSize: 13
                                        font.bold: true
                                        Layout.fillWidth: true
                                    }
                                    Text {
                                        text: "CSR: " + modelData.csr.toLocaleString()
                                        color: modelData.csr >= 2000 ? "#86efac" : "#fca5a5"
                                        font.pixelSize: 11
                                    }
                                    Text {
                                        text: "eCSC: " + modelData.ecsc + "%"
                                        color: "#e5e7eb"
                                        font.pixelSize: 11
                                        font.bold: true
                                    }
                                }

                                Rectangle {
                                    Layout.fillWidth: true
                                    height: 6
                                    radius: 3
                                    color: "#374151"
                                    Rectangle {
                                        width: Math.min(parent.width, parent.width * (modelData.ecsc / 100.0))
                                        height: parent.height
                                        radius: 3
                                        color: root.incomeColor(modelData.income)
                                    }
                                }

                                Text {
                                    text: modelData.region + " • " + modelData.oph + " ophthalmologists/M"
                                    color: "#9ca3af"
                                    font.pixelSize: 10
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
