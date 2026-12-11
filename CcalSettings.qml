import QtQuick
import qs.Common
import qs.Widgets
import qs.Modules.Plugins
import qs.Services
import "./components"

PluginSettings {
    id: root
    pluginId: "chineseCalendar"

    StyledText {
        text: "农历插件设置"
        font.pixelSize: Theme.fontSizeLarge
        font.weight: Font.Bold
        color: Theme.surfaceText
    }

    StyledText {
        width: parent.width
        text: "在状态栏显示当前日期，点击可查看完整农历日历。"
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.surfaceVariantText
        wrapMode: Text.WordWrap
    }

    StyledRect {
        width: parent.width
        height: 1
        color: Theme.surfaceVariant
    }

    StyledText {
        text: "日历显示"
        font.pixelSize: Theme.fontSizeMedium
        font.weight: Font.DemiBold
        color: Theme.surfaceText
    }

    ToggleSetting {
        settingKey: "highlightWeekends"
        label: "高亮周末"
        description: "在卡片和弹出日历中突出显示周末日期及星期标题"
        defaultValue: false
    }

    SelectionSetting {
        settingKey: "showWeekNumbers"
        label: "显示周数"
        options: [
            { label: "跟随 DMS 设置", value: "system" },
            { label: "显示", value: "show" },
            { label: "隐藏", value: "hide" }
        ]
        defaultValue: "system"
    }

    SelectionSetting {
        settingKey: "firstDayOfWeek"
        label: "每周起始日"
        options: [
            { label: "跟随 DMS 设置", value: "system" },
            { label: "跟随区域设置", value: "-1" },
            { label: "星期一", value: "1" },
            { label: "星期二", value: "2" },
            { label: "星期三", value: "3" },
            { label: "星期四", value: "4" },
            { label: "星期五", value: "5" },
            { label: "星期六", value: "6" },
            { label: "星期日", value: "7" }
        ]
        defaultValue: "system"
    }

    StyledRect {
        width: parent.width
        height: 1
        color: Theme.surfaceVariant
    }

    // Date format section
    StyledText {
        text: "日期格式"
        font.pixelSize: Theme.fontSizeMedium
        font.weight: Font.DemiBold
        color: Theme.surfaceText
    }

    StyledRect {
        width: parent.width
        height: 1
        color: Theme.surfaceVariant
    }

    Column {
        width: parent.width
        spacing: Theme.spacingM

        StringSetting {
            id: dateFormatSetting
            settingKey: "dateFormat"
            label: "格式字符串"
            description: "使用 d、M、yyyy 等表示日期，LL 表示农历日期"
            placeholder: "例如：ddd MM月dd日 LL"
            defaultValue: "ddd MM月dd日 LL"
        }

        // Quick format presets
        StyledText {
            text: "快捷预设"
            font.pixelSize: Theme.fontSizeSmall
            color: Theme.surfaceVariantText
        }

        Row {
            width: parent.width
            spacing: Theme.spacingS

            Repeater {
                model: [
                    { label: "ddd MM月dd日 LL", format: "ddd MM月dd日 LL" },
                    { label: "yyyy/MM/dd LL", format: "yyyy/MM/dd LL" },
                    { label: "MM/dd LL", format: "MM/dd LL" },
                    { label: "LL", format: "LL" }
                ]

                Rectangle {
                    readonly property string previewText: {
                        const v = ChineseCalendarService.dataVersion
                        return ChineseCalendarService.formatDate(modelData.format)
                    }

                    width: (parent.width - Theme.spacingS * 3) / 4
                    height: 48
                    radius: Theme.cornerRadius
                    color: mouseArea.containsMouse ? Theme.withAlpha(Theme.primary, 0.1) : Theme.surfaceContainerHigh
                    border.width: 1
                    border.color: Theme.outlineVariant

                    Column {
                        anchors.centerIn: parent
                        spacing: 2

                        StyledText {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: previewText
                            font.pixelSize: Theme.fontSizeSmall
                            color: Theme.primary
                            font.weight: Font.Medium
                        }

                        StyledText {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: modelData.format
                            font.pixelSize: Theme.fontSizeSmall - 2
                            color: Theme.withAlpha(Theme.surfaceVariantText, 0.7)
                        }
                    }

                    MouseArea {
                        id: mouseArea
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onClicked: {
                            root.saveValue("dateFormat", modelData.format)
                            // Trigger reload to update the text field
                            Qt.callLater(function() {
                                dateFormatSetting.loadValue()
                            })
                        }
                    }
                }
            }
        }

        // Format legend
        StyledRect {
            width: parent.width
            height: formatHelpColumn.height + Theme.spacingM * 2
            radius: Theme.cornerRadius
            color: Theme.surfaceContainerHigh

            Column {
                id: formatHelpColumn
                width: parent.width
                anchors.top: parent.top
                anchors.margins: Theme.spacingM
                spacing: Theme.spacingXS

                StyledText {
                    text: "格式说明"
                    font.pixelSize: Theme.fontSizeSmall
                    color: Theme.primary
                    font.weight: Font.Medium
                }

                Column {
                    width: parent.width
                    spacing: 2

                    StyledText { text: "• d/dd - 日期 (3/03)"; font.pixelSize: Theme.fontSizeSmall; color: Theme.surfaceVariantText }
                    StyledText { text: "• ddd/dddd - 星期 (三/星期三)"; font.pixelSize: Theme.fontSizeSmall; color: Theme.surfaceVariantText }
                    StyledText { text: "• M/MM/MMMM - 月份 (2/02/二月)"; font.pixelSize: Theme.fontSizeSmall; color: Theme.surfaceVariantText }
                    StyledText { text: "• yyyy - 年份 (2025)"; font.pixelSize: Theme.fontSizeSmall; color: Theme.surfaceVariantText }
                    StyledText { text: "• LL - 农历日 (廿一)"; font.pixelSize: Theme.fontSizeSmall; color: Theme.surfaceVariantText }
                    StyledText { text: "• LLL - 农历月日 (正月廿一)"; font.pixelSize: Theme.fontSizeSmall; color: Theme.surfaceVariantText }
                    StyledText { text: "• LLLL - 完整农历 (丙午年正月大17日始廿一)"; font.pixelSize: Theme.fontSizeSmall; color: Theme.surfaceVariantText }
                    StyledText { text: "• LY - 干支 (丙午)"; font.pixelSize: Theme.fontSizeSmall; color: Theme.surfaceVariantText }
                    StyledText { text: "• LA - 生肖 (马)"; font.pixelSize: Theme.fontSizeSmall; color: Theme.surfaceVariantText }
                }
            }
        }
    }

    StyledRect {
        width: parent.width
        height: 1
        color: Theme.surfaceVariant
    }

    StyledText {
        text: "假期数据需要系统安装 curl 命令并保持网络连接。"
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.surfaceVariantText
        wrapMode: Text.WordWrap
        width: parent.width
    }
}
