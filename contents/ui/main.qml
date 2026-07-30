import QtQuick
import QtQuick.Layouts
import QtQml
import org.kde.plasma.plasmoid
import org.kde.plasma.components as PlasmaComponents
import org.kde.plasma.plasma5support as Plasma5Support
import org.kde.plasma.extras as PlasmaExtras
import org.kde.kirigami as Kirigami
import "languages.js" as Languages

PlasmoidItem {
    id: root

    hideOnWindowDeactivate: !plasmoid.configuration.pin

    readonly property var availableLanguages: Languages.all()
    property string detectedSourceLanguageCode: ""
    property string detectedSourceLanguageLabel: ""
    readonly property string autoSourceLabel: detectedSourceLanguageLabel.length ? qsTr("Auto (%1)").arg(detectedSourceLanguageLabel) : qsTr("Auto")
    readonly property var sourceLanguages: [
        {
            label: autoSourceLabel,
            code: ""
        }
    ].concat(availableLanguages)

    property bool isTranslating: false
    property string lastCommandSource: ""
    property string errorMessage: ""
    property string sourceText: ""
    property string translatedText: ""
    property string lastSourceLanguageCode: "pt-BR"
    property string pendingDetectionText: ""
    property bool detectionInProgress: false
    property string detectionCommandSource: ""
    property string detectionOutputBuffer: ""
    property bool targetLanguageSyncInProgress: false
    property bool translationPendingAfterDetection: false

    property int sourceLanguageIndex: 0

    property int targetLanguageIndex: (function () {
            const index = Languages.indexFor("en");
            if (index >= 0) {
                return index;
            }
            return availableLanguages.length > 1 ? 1 : (availableLanguages.length ? 0 : -1);
        })()

    property bool autoTranslate: true
    property int autoTranslateDelay: 500
    property string lastAutoTranslatedText: ""
    property bool manualTranslationTriggered: false

    Binding {
        target: root
        property: "autoTranslate"
        value: plasmoid.configuration.autoTranslate
        when: plasmoid.configuration.autoTranslate !== undefined
    }

    Binding {
        target: root
        property: "autoTranslateDelay"
        value: plasmoid.configuration.autoTranslateDelay
        when: plasmoid.configuration.autoTranslateDelay !== undefined
    }

    onAutoTranslateDelayChanged: {
        autoTranslateTimer.interval = root.autoTranslateDelay;
    }

    onSourceLanguageIndexChanged: {
        if (root.sourceLanguageIndex === 0) {
            if (root.detectionCommandSource.length) {
                languageDetector.disconnectSource(root.detectionCommandSource);
                root.detectionCommandSource = "";
            }
            root.detectedSourceLanguageCode = "";
            root.detectedSourceLanguageLabel = "";
            root.pendingDetectionText = "";
            root.detectionInProgress = false;
            root.detectionOutputBuffer = "";
            root.translationPendingAfterDetection = false;
        } else {
            const code = sourceLanguageCode();
            if (code.length) {
                root.lastSourceLanguageCode = code;
            }
            root.detectedSourceLanguageCode = "";
            root.detectedSourceLanguageLabel = "";
            root.detectionOutputBuffer = "";
        }
        root.lastAutoTranslatedText = "";
    }

    Plasma5Support.DataSource {
        id: languageDetector
        engine: "executable"
        connectedSources: []

        onNewData: function (source, data) {
            if (source !== root.detectionCommandSource) {
                return;
            }

            root.detectionOutputBuffer += data.stdout || "";
            const stderrOutput = (data.stderr || "").trim();

            if (stderrOutput.length) {
                root.errorMessage = stderrOutput;
            }

            const trimmed = root.detectionOutputBuffer.trim();
            if (!trimmed.length) {
                return;
            }

            const lines = trimmed.split(/\r?\n/);
            let label = lines.length ? lines[0].trim() : "";
            let detectedCode = "";
            for (let i = 0; i < lines.length; ++i) {
                const line = lines[i];
                if (line.startsWith("Code")) {
                    const parts = line.trim().split(/\s+/);
                    detectedCode = parts.length ? parts[parts.length - 1] : "";
                    break;
                }
            }

            if (!detectedCode.length) {
                return;
            }

            if (!label.length) {
                const fallbackLabel = Languages.labelFor(detectedCode);
                if (fallbackLabel.length) {
                    label = fallbackLabel;
                }
            }

            if (label.length) {
                root.detectedSourceLanguageLabel = label;
            }

            if (detectedCode.length) {
                root.detectedSourceLanguageCode = detectedCode;
                root.lastSourceLanguageCode = detectedCode;
            }

            root.detectionOutputBuffer = "";
            root.detectionInProgress = false;
            languageDetector.disconnectSource(source);
            root.detectionCommandSource = "";

            if (root.translationPendingAfterDetection) {
                root.translationPendingAfterDetection = false;

                if (detectedCode.length) {
                    const desired = desiredTargetCode(detectedCode);
                    if (desired.length && desired !== targetLanguageCode()) {
                        setTargetLanguageByCode(desired);
                    }
                }

                const srcCode = sourceLanguageCode();
                const tgtCode = targetLanguageCode();

                if (!tgtCode.length) {
                    root.errorMessage = i18n("Select an output language.");
                    root.isTranslating = false;
                    return;
                }

                if (srcCode.length && srcCode === tgtCode) {
                    root.translatedText = root.sourceText;
                    root.errorMessage = "";
                    root.isTranslating = false;
                    return;
                }

                root.detectedSourceLanguageCode = "";
                root.detectedSourceLanguageLabel = "";
                executeTranslation(srcCode, tgtCode);
            }
        }

        onSourceDisconnected: function (source) {
            if (source === root.detectionCommandSource) {
                root.detectionCommandSource = "";
                root.detectionInProgress = false;
                root.detectionOutputBuffer = "";

                if (root.translationPendingAfterDetection) {
                    root.translationPendingAfterDetection = false;
                    const srcCode = sourceLanguageCode();
                    const tgtCode = targetLanguageCode();
                    if (tgtCode.length) {
                        executeTranslation(srcCode, tgtCode);
                    } else {
                        root.errorMessage = i18n("Select an output language.");
                        root.isTranslating = false;
                    }
                }
            }
        }
    }

    function sourceLanguageCode() {
        if (root.sourceLanguageIndex < 0 || root.sourceLanguageIndex >= root.sourceLanguages.length) {
            return "";
        }
        return root.sourceLanguages[root.sourceLanguageIndex].code;
    }

    function targetLanguageCode() {
        if (root.targetLanguageIndex < 0 || root.targetLanguageIndex >= root.availableLanguages.length) {
            return "";
        }
        return root.availableLanguages[root.targetLanguageIndex].code;
    }

    function setSourceLanguageByCode(code) {
        if (!code || !code.length) {
            root.sourceLanguageIndex = 0;
            return true;
        }

        const index = Languages.indexFor(code);
        if (index >= 0) {
            root.sourceLanguageIndex = index + 1;
            root.lastSourceLanguageCode = code;
            root.detectedSourceLanguageCode = "";
            root.detectedSourceLanguageLabel = "";
            return true;
        }

        root.sourceLanguageIndex = 0;
        return false;
    }

    function setTargetLanguageByCode(code) {
        if (!code || !code.length) {
            return false;
        }

        const index = Languages.indexFor(code);
        if (index >= 0) {
            root.targetLanguageSyncInProgress = true;
            root.targetLanguageIndex = index;
            Qt.callLater(function () {
                root.targetLanguageSyncInProgress = false;
            });
            return true;
        }

        return false;
    }

    function startDetection(text) {
        if (!text || !text.length) {
            return;
        }

        const command = `trans -no-ansi -identify ${shellQuote(text)}`;
        root.detectionCommandSource = command;
        root.detectionOutputBuffer = "";
        root.detectionInProgress = true;
        languageDetector.connectSource(command);
    }

    function shellQuote(text) {
        return "'" + text.replace(/'/g, "'\"'\"'") + "'";
    }

    function copyTextAreaContent(area, focusTarget) {
        if (!area || !area.text || !area.text.length) {
            return;
        }

        const hadFocus = area.activeFocus;
        const previousCursorPosition = area.cursorPosition;
        const previousSelectionStart = area.selectionStart;
        const previousSelectionEnd = area.selectionEnd;

        area.forceActiveFocus();
        area.selectAll();
        area.copy();

        if (previousSelectionStart !== previousSelectionEnd) {
            area.select(previousSelectionStart, previousSelectionEnd);
        } else {
            area.deselect();
            area.cursorPosition = previousCursorPosition;
        }

        const target = focusTarget || (hadFocus ? area : null);
        if (target) {
            Qt.callLater(function () {
                target.forceActiveFocus();
            });
        }
    }

    function languageCodesMatch(a, b) {
        if (!a.length || !b.length) {
            return false;
        }
        if (a === b) {
            return true;
        }
        return a.startsWith(b + "-") || b.startsWith(a + "-");
    }

    function autoTargetActive() {
        const n = plasmoid.configuration.nativeLanguage;
        const f = plasmoid.configuration.favoriteLanguage;
        return n && f && n.length > 0 && f.length > 0 && !languageCodesMatch(n, f);
    }

    function desiredTargetCode(detectedCode) {
        if (!detectedCode.length) {
            return "";
        }
        return languageCodesMatch(detectedCode, plasmoid.configuration.nativeLanguage) ? plasmoid.configuration.favoriteLanguage : plasmoid.configuration.nativeLanguage;
    }

    function executeTranslation(sourceCode, targetCode) {
        const quotedText = shellQuote(root.sourceText);
        const languageArgument = sourceCode.length ? `${sourceCode}:${targetCode}` : `:${targetCode}`;
        const command = `trans -b ${languageArgument} ${quotedText}`;

        root.translatedText = "";
        root.errorMessage = "";
        root.isTranslating = true;
        lastCommandSource = command;
        translator.connectSource(command);
    }

    function runTranslation() {
        if (lastCommandSource) {
            translator.disconnectSource(lastCommandSource);
            lastCommandSource = "";
        }

        if (root.detectionCommandSource.length) {
            languageDetector.disconnectSource(root.detectionCommandSource);
            root.detectionCommandSource = "";
            root.detectionInProgress = false;
            root.detectionOutputBuffer = "";
        }

        root.translationPendingAfterDetection = false;

        const trimmedText = root.sourceText.trim();
        if (!trimmedText.length) {
            root.translatedText = "";
            root.errorMessage = "";
            root.isTranslating = false;
            return;
        }

        if (autoTargetActive() && root.sourceLanguageIndex === 0) {
            root.translationPendingAfterDetection = true;
            root.isTranslating = true;
            startDetection(trimmedText);
            return;
        }

        const sourceCode = sourceLanguageCode();
        const targetCode = targetLanguageCode();

        if (!targetCode.length) {
            root.errorMessage = i18n("Select an output language.");
            root.isTranslating = false;
            return;
        }

        if (sourceCode.length && sourceCode === targetCode) {
            root.translatedText = root.sourceText;
            root.errorMessage = "";
            root.isTranslating = false;
            return;
        }

        if (sourceCode.length) {
            root.pendingDetectionText = "";
        } else {
            root.pendingDetectionText = trimmedText;
        }
        root.detectedSourceLanguageCode = "";
        root.detectedSourceLanguageLabel = "";

        executeTranslation(sourceCode, targetCode);
    }

    function swapLanguages() {
        const sourceCode = sourceLanguageCode();
        const targetCode = targetLanguageCode();
        const detectedCode = root.detectedSourceLanguageCode;
        const previousLastSource = root.lastSourceLanguageCode;

        setSourceLanguageByCode(targetCode);

        let targetSet = false;
        if (sourceCode.length) {
            targetSet = setTargetLanguageByCode(sourceCode);
        }
        if (!targetSet && detectedCode.length) {
            targetSet = setTargetLanguageByCode(detectedCode);
        }
        if (!targetSet && previousLastSource.length) {
            setTargetLanguageByCode(previousLastSource);
        }

        const previousSourceText = root.sourceText;
        const previousTranslatedText = root.translatedText;
        root.sourceText = previousTranslatedText.length ? previousTranslatedText : previousSourceText;
        root.translatedText = previousSourceText;

        root.lastAutoTranslatedText = "";

        Qt.callLater(function () {
            if (root.sourceText.trim().length) {
                root.runTranslation();
            }
        });
    }

    Plasma5Support.DataSource {
        id: translator
        engine: "executable"
        connectedSources: []

        onNewData: function (source, data) {
            if (source !== root.lastCommandSource) {
                return;
            }

            const stdoutText = data.stdout || "";
            const stderrOutput = (data.stderr || "").trim();

            root.translatedText = stdoutText.trim();
            if (stderrOutput.length) {
                root.errorMessage = stderrOutput;
            } else {
                root.errorMessage = "";
            }
            root.isTranslating = false;

            translator.disconnectSource(source);
            root.lastCommandSource = "";

            root.manualTranslationTriggered = false;

            const detectionText = root.pendingDetectionText;
            root.pendingDetectionText = "";
            if (detectionText.length) {
                startDetection(detectionText);
            }
        }

        onSourceDisconnected: function (source) {
            if (source === root.lastCommandSource) {
                root.lastCommandSource = "";
                root.isTranslating = false;
            }
        }
    }

    Timer {
        id: autoTranslateTimer
        interval: root.autoTranslateDelay
        repeat: false
        onTriggered: {
            const trimmedText = root.sourceText.trim();

            if (root.autoTranslate && !root.manualTranslationTriggered && trimmedText.length > 0 && !root.isTranslating && trimmedText !== root.lastAutoTranslatedText && trimmedText !== root.translatedText) {
                root.lastAutoTranslatedText = trimmedText;
                root.runTranslation();
            }
        }
    }

    fullRepresentation: PlasmaExtras.Representation {
        id: mainLayout

        Layout.minimumWidth: Kirigami.Units.gridUnit * 20
        Layout.minimumHeight: Kirigami.Units.gridUnit * 10
        Layout.preferredWidth: Layout.minimumWidth
        Layout.preferredHeight: Layout.minimumHeight

        spacing: Kirigami.Units.largeSpacing

        header: PlasmaExtras.PlasmoidHeading {
            RowLayout {
                id: languageSelectorRow
                anchors.fill: parent
                Layout.fillWidth: true
                spacing: Kirigami.Units.smallSpacing

                PlasmaComponents.ComboBox {
                    id: sourceLanguageCombo
                    Layout.fillWidth: true
                    Layout.preferredWidth: 1
                    Layout.minimumWidth: 0
                    model: root.sourceLanguages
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
                    enabled: (root.sourceLanguageIndex !== 0 || root.detectedSourceLanguageCode.length > 0) && !root.detectionInProgress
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
                            root.lastAutoTranslatedText = "";
                        }
                        if (!root.targetLanguageSyncInProgress && root.sourceText.trim().length) {
                            root.runTranslation();
                        }
                    }
                }

                PlasmaComponents.ToolButton {
                    id: pinButton
                    checkable: true
                    checked: plasmoid.configuration.pin
                    onToggled: plasmoid.configuration.pin = checked
                    display: PlasmaComponents.AbstractButton.IconOnly
                    icon.name: "window-pin"
                    text: i18n("Keep Open")
                    PlasmaComponents.ToolTip { text: pinButton.text }
                }
            }
        }

        ColumnLayout {
            anchors {
                fill: parent
                topMargin: -Kirigami.Units.smallSpacing + 1 // Fix for weird bottom margin in PlasmoidHeading
            }

            RowLayout {
                id: textAreasRow
                Layout.fillWidth: true
                Layout.fillHeight: true
                spacing: Kirigami.Units.smallSpacing

                Item {
                    id: sourceTextAreaContainer
                    Layout.fillWidth: true
                    Layout.preferredWidth: 1
                    Layout.minimumWidth: 0
                    Layout.fillHeight: true

                    PlasmaComponents.TextArea {
                        id: sourceTextArea
                        anchors.fill: parent
                        focus: true
                        wrapMode: TextEdit.WordWrap
                        placeholderText: ""
                        text: root.sourceText
                        Component.onCompleted: Qt.callLater(function () {
                            sourceTextArea.forceActiveFocus();
                        })
                        onTextChanged: {
                            root.sourceText = text;

                            if (root.autoTranslate && text.trim().length > 0) {
                                autoTranslateTimer.restart();
                            } else if (text.trim().length === 0) {
                                autoTranslateTimer.stop();
                                root.translatedText = "";
                                root.lastAutoTranslatedText = "";
                            }
                        }
                        Keys.onPressed: function (event) {
                            if ((event.modifiers & Qt.ControlModifier) && (event.key === Qt.Key_Return || event.key === Qt.Key_Enter)) {
                                event.accepted = true;
                                root.manualTranslationTriggered = true;
                                autoTranslateTimer.stop();
                                root.runTranslation();
                            }
                        }
                    }

                    HoverHandler {
                        id: sourceTextAreaHoverHandler
                    }

                    PlasmaComponents.ToolButton {
                        id: sourceCopyButton
                        anchors.top: parent.top
                        anchors.right: parent.right
                        anchors.margins: Kirigami.Units.smallSpacing
                        icon.name: "edit-copy"
                        Accessible.name: i18n("Copy original text")
                        visible: sourceTextAreaHoverHandler.hovered
                        enabled: sourceTextArea.text.length > 0
                        z: 1
                        onClicked: root.copyTextAreaContent(sourceTextArea, sourceTextArea)
                    }

                    PlasmaComponents.ToolButton {
                        id: sourceClearButton
                        anchors.top: sourceCopyButton.bottom
                        anchors.right: parent.right
                        anchors.margins: Kirigami.Units.smallSpacing
                        icon.name: "edit-clear"
                        Accessible.name: i18n("Clear source text")
                        visible: sourceTextAreaHoverHandler.hovered
                        enabled: sourceTextArea.text.length > 0
                        z: 1
                        onClicked: {
                            sourceTextArea.text = "";
                            sourceTextArea.forceActiveFocus();
                        }
                    }
                }

                Item {
                    id: translatedTextAreaContainer
                    Layout.fillWidth: true
                    Layout.preferredWidth: 1
                    Layout.minimumWidth: 0
                    Layout.fillHeight: true

                    PlasmaComponents.TextArea {
                        id: translatedTextArea
                        anchors.fill: parent
                        readOnly: true
                        wrapMode: TextEdit.WordWrap
                        placeholderText: root.isTranslating ? "..." : ""
                        text: root.translatedText
                    }

                    HoverHandler {
                        id: translatedTextAreaHoverHandler
                    }

                    PlasmaComponents.ToolButton {
                        id: translatedCopyButton
                        anchors.top: parent.top
                        anchors.right: parent.right
                        anchors.margins: Kirigami.Units.smallSpacing
                        icon.name: "edit-copy"
                        Accessible.name: i18n("Copy translated text")
                        visible: translatedTextAreaHoverHandler.hovered
                        enabled: translatedTextArea.text.length > 0
                        z: 1
                        onClicked: root.copyTextAreaContent(translatedTextArea, sourceTextArea)
                    }

                    PlasmaComponents.ToolButton {
                        id: translatedClearButton
                        anchors.top: translatedCopyButton.bottom
                        anchors.right: parent.right
                        anchors.margins: Kirigami.Units.smallSpacing
                        icon.name: "edit-clear"
                        Accessible.name: i18n("Clear translated text")
                        visible: translatedTextAreaHoverHandler.hovered
                        enabled: translatedTextArea.text.length > 0
                        z: 1
                        onClicked: root.translatedText = ""
                    }
                }
            }

            Kirigami.InlineMessage {
                Layout.fillWidth: true
                visible: root.errorMessage.length > 0
                type: Kirigami.MessageType.Error
                text: root.errorMessage
            }
        }

        Connections {
            target: root
            function onExpandedChanged() {
                if (root.expanded) {
                    Qt.callLater(function () {
                        sourceTextArea.forceActiveFocus();
                    });
                }
            }
        }
    }
}
