import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.components as PlasmaComponents
import org.kde.plasma.plasma5support as Plasma5Support
import org.kde.kirigami as Kirigami

PlasmoidItem {
    id: root

    readonly property var availableLanguages: [
        {
            label: "Português",
            code: "pt"
        },
        {
            label: "Inglês",
            code: "en"
        },
        {
            label: "Espanhol",
            code: "es"
        },
        {
            label: "Francês",
            code: "fr"
        },
        {
            label: "Alemão",
            code: "de"
        }
    ]

    property bool isTranslating: false
    property string lastCommandSource: ""
    property string errorMessage: ""
    property string sourceText: ""
    property string translatedText: ""
    property int sourceLanguageIndex: 0
    property int targetLanguageIndex: 1

    function languageCode(index) {
        if (index < 0 || index >= availableLanguages.length) {
            return "auto";
        }
        return availableLanguages[index].code;
    }

    function shellQuote(text) {
        return "'" + text.replace(/'/g, "'\"'\"'") + "'";
    }

    function runTranslation() {
        if (lastCommandSource) {
            translator.disconnectSource(lastCommandSource);
            lastCommandSource = "";
        }

        const trimmedText = root.sourceText.trim();
        if (!trimmedText.length) {
            root.translatedText = "";
            root.errorMessage = "";
            root.isTranslating = false;
            return;
        }

        const sourceCode = languageCode(root.sourceLanguageIndex);
        const targetCode = languageCode(root.targetLanguageIndex);

        if (sourceCode === targetCode) {
            root.translatedText = root.sourceText;
            root.errorMessage = "";
            root.isTranslating = false;
            return;
        }

        const command = `trans -b ${sourceCode}:${targetCode} ${shellQuote(root.sourceText)}`;

        root.translatedText = "";
        root.errorMessage = "";
        root.isTranslating = true;
        lastCommandSource = command;
        translator.connectSource(command);
    }

    function swapLanguages() {
        const currentSourceIndex = root.sourceLanguageIndex;
        root.sourceLanguageIndex = root.targetLanguageIndex;
        root.targetLanguageIndex = currentSourceIndex;

        const previousSourceText = root.sourceText;
        const previousTranslatedText = root.translatedText;
        root.sourceText = previousTranslatedText.length ? previousTranslatedText : previousSourceText;
        root.translatedText = previousSourceText;
    }

    Plasma5Support.DataSource {
        id: translator
        engine: "executable"
        connectedSources: []

        onNewData: function (source, data) {
            if (source !== root.lastCommandSource) {
                return;
            }

            const output = (data.stdout || "").trim();
            const stderrOutput = (data.stderr || "").trim();

            root.translatedText = output;
            root.errorMessage = stderrOutput;
            root.isTranslating = false;

            translator.disconnectSource(source);
            root.lastCommandSource = "";
        }

        onSourceDisconnected: function (source) {
            if (source === root.lastCommandSource) {
                root.lastCommandSource = "";
                root.isTranslating = false;
            }
        }
    }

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
                textRole: "label"
                currentIndex: root.sourceLanguageIndex
                onCurrentIndexChanged: {
                    if (root.sourceLanguageIndex !== currentIndex) {
                        root.sourceLanguageIndex = currentIndex;
                    }
                }
            }

            PlasmaComponents.ToolButton {
                id: swapButton
                Layout.preferredWidth: Kirigami.Units.gridUnit * 2
                Layout.alignment: Qt.AlignVCenter
                icon.name: "boost"
                Accessible.name: "Trocar idiomas"
                onClicked: root.swapLanguages()
            }

            PlasmaComponents.ComboBox {
                id: targetLanguageCombo
                Layout.fillWidth: true
                Layout.preferredWidth: 1
                Layout.minimumWidth: 0
                model: root.availableLanguages
                textRole: "label"
                currentIndex: root.targetLanguageIndex
                onCurrentIndexChanged: {
                    if (root.targetLanguageIndex !== currentIndex) {
                        root.targetLanguageIndex = currentIndex;
                    }
                }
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
                text: root.sourceText
                onTextChanged: {
                    root.sourceText = text;
                }
                Keys.onPressed: function (event) {
                    if ((event.modifiers & Qt.ControlModifier) && (event.key === Qt.Key_Return || event.key === Qt.Key_Enter)) {
                        event.accepted = true;
                        root.runTranslation();
                    }
                }
            }

            PlasmaComponents.TextArea {
                id: translatedTextArea
                Layout.fillWidth: true
                Layout.preferredWidth: 1
                Layout.minimumWidth: 0
                Layout.fillHeight: true
                readOnly: true
                wrapMode: TextEdit.WordWrap
                placeholderText: root.isTranslating ? "Traduzindo..." : "O texto traduzido aparecerá aqui."
                text: root.translatedText
            }
        }

        Kirigami.InlineMessage {
            Layout.fillWidth: true
            visible: root.errorMessage.length > 0
            type: Kirigami.MessageType.Error
            text: root.errorMessage
        }
    }
}
