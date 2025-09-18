import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.components as PlasmaComponents
import org.kde.kirigami as Kirigami

PlasmoidItem {
    id: root

    readonly property var availableLanguages: ["Português", "Inglês", "Espanhol", "Francês", "Alemão"]

    fullRepresentation: ColumnLayout {
        id: mainLayout

        Layout.minimumWidth: Kirigami.Units.gridUnit * 20
        Layout.minimumHeight: Kirigami.Units.gridUnit * 10
        Layout.preferredWidth: Layout.minimumWidth
        Layout.preferredHeight: Layout.minimumHeight

        spacing: Kirigami.Units.largeSpacing

        RowLayout {
            id: languageSelectorRow
            Layout.fillWidth: true
            spacing: Kirigami.Units.smallSpacing

            PlasmaComponents.ComboBox {
                id: sourceLanguageCombo
                Layout.fillWidth: true
                Layout.preferredWidth: 1
                Layout.minimumWidth: 0
                model: root.availableLanguages
                currentIndex: 0
            }

            PlasmaComponents.ToolButton {
                id: swapButton
                Layout.preferredWidth: Kirigami.Units.gridUnit * 2
                Layout.alignment: Qt.AlignVCenter
                icon.name: "boost"
                Accessible.name: "Trocar idiomas"
            }

            PlasmaComponents.ComboBox {
                id: targetLanguageCombo
                Layout.fillWidth: true
                Layout.preferredWidth: 1
                Layout.minimumWidth: 0
                model: root.availableLanguages
                currentIndex: 1
            }
        }

        RowLayout {
            id: textAreasRow
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: Kirigami.Units.smallSpacing

            PlasmaComponents.TextArea {
                id: sourceTextArea
                Layout.fillWidth: true
                Layout.preferredWidth: 1
                Layout.minimumWidth: 0
                Layout.fillHeight: true
                wrapMode: TextEdit.WordWrap
                placeholderText: "Digite o texto a ser traduzido..."
                text: "Olá! Este é um texto de exemplo para testar o layout do Klaro."
            }

            PlasmaComponents.TextArea {
                id: translatedTextArea
                Layout.fillWidth: true
                Layout.preferredWidth: 1
                Layout.minimumWidth: 0
                Layout.fillHeight: true
                readOnly: true
                wrapMode: TextEdit.WordWrap
                placeholderText: "O texto traduzido aparecerá aqui."
                text: "Hello! This is a sample text used to validate the Klaro layout."
            }
        }
    }
}
