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
            label: "Afrikaans",
            code: "af"
        },
        {
            label: "Albanian",
            code: "sq"
        },
        {
            label: "Amharic",
            code: "am"
        },
        {
            label: "Arabic",
            code: "ar"
        },
        {
            label: "Armenian",
            code: "hy"
        },
        {
            label: "Assamese",
            code: "as"
        },
        {
            label: "Aymara",
            code: "ay"
        },
        {
            label: "Azerbaijani",
            code: "az"
        },
        {
            label: "Bambara",
            code: "bm"
        },
        {
            label: "Bashkir",
            code: "ba"
        },
        {
            label: "Basque",
            code: "eu"
        },
        {
            label: "Belarusian",
            code: "be"
        },
        {
            label: "Bengali",
            code: "bn"
        },
        {
            label: "Bhojpuri",
            code: "bho"
        },
        {
            label: "Bosnian",
            code: "bs"
        },
        {
            label: "Breton",
            code: "br"
        },
        {
            label: "Bulgarian",
            code: "bg"
        },
        {
            label: "Cantonese",
            code: "yue"
        },
        {
            label: "Catalan",
            code: "ca"
        },
        {
            label: "Cebuano",
            code: "ceb"
        },
        {
            label: "Cherokee",
            code: "chr"
        },
        {
            label: "Chichewa",
            code: "ny"
        },
        {
            label: "Chinese (Literary)",
            code: "lzh"
        },
        {
            label: "Chinese (Simplified)",
            code: "zh-CN"
        },
        {
            label: "Chinese (Traditional)",
            code: "zh-TW"
        },
        {
            label: "Chuvash",
            code: "cv"
        },
        {
            label: "Corsican",
            code: "co"
        },
        {
            label: "Croatian",
            code: "hr"
        },
        {
            label: "Czech",
            code: "cs"
        },
        {
            label: "Danish",
            code: "da"
        },
        {
            label: "Dari",
            code: "prs"
        },
        {
            label: "Dhivehi",
            code: "dv"
        },
        {
            label: "Dogri",
            code: "doi"
        },
        {
            label: "Dutch",
            code: "nl"
        },
        {
            label: "Dzongkha",
            code: "dz"
        },
        {
            label: "Eastern Mari",
            code: "mhr"
        },
        {
            label: "English",
            code: "en"
        },
        {
            label: "Esperanto",
            code: "eo"
        },
        {
            label: "Estonian",
            code: "et"
        },
        {
            label: "Ewe",
            code: "ee"
        },
        {
            label: "Faroese",
            code: "fo"
        },
        {
            label: "Fijian",
            code: "fj"
        },
        {
            label: "Filipino",
            code: "tl"
        },
        {
            label: "Finnish",
            code: "fi"
        },
        {
            label: "French",
            code: "fr"
        },
        {
            label: "French (Canadian)",
            code: "fr-CA"
        },
        {
            label: "Frisian",
            code: "fy"
        },
        {
            label: "Galician",
            code: "gl"
        },
        {
            label: "Georgian",
            code: "ka"
        },
        {
            label: "German",
            code: "de"
        },
        {
            label: "Greek",
            code: "el"
        },
        {
            label: "Greenlandic",
            code: "kl"
        },
        {
            label: "Guarani",
            code: "gn"
        },
        {
            label: "Gujarati",
            code: "gu"
        },
        {
            label: "Haitian Creole",
            code: "ht"
        },
        {
            label: "Hausa",
            code: "ha"
        },
        {
            label: "Hawaiian",
            code: "haw"
        },
        {
            label: "Hebrew",
            code: "he"
        },
        {
            label: "Hill Mari",
            code: "mrj"
        },
        {
            label: "Hindi",
            code: "hi"
        },
        {
            label: "Hmong",
            code: "hmn"
        },
        {
            label: "Hungarian",
            code: "hu"
        },
        {
            label: "Icelandic",
            code: "is"
        },
        {
            label: "Igbo",
            code: "ig"
        },
        {
            label: "Ilocano",
            code: "ilo"
        },
        {
            label: "Indonesian",
            code: "id"
        },
        {
            label: "Interlingue",
            code: "ie"
        },
        {
            label: "Inuinnaqtun",
            code: "ikt"
        },
        {
            label: "Inuktitut",
            code: "iu"
        },
        {
            label: "Inuktitut (Latin)",
            code: "iu-Latn"
        },
        {
            label: "Irish",
            code: "ga"
        },
        {
            label: "Italian",
            code: "it"
        },
        {
            label: "Japanese",
            code: "ja"
        },
        {
            label: "Javanese",
            code: "jv"
        },
        {
            label: "Kannada",
            code: "kn"
        },
        {
            label: "Kazakh",
            code: "kk"
        },
        {
            label: "Khmer",
            code: "km"
        },
        {
            label: "Kinyarwanda",
            code: "rw"
        },
        {
            label: "Klingon",
            code: "tlh-Latn"
        },
        {
            label: "Konkani",
            code: "gom"
        },
        {
            label: "Korean",
            code: "ko"
        },
        {
            label: "Krio",
            code: "kri"
        },
        {
            label: "Kurdish (Central)",
            code: "ckb"
        },
        {
            label: "Kurdish (Northern)",
            code: "ku"
        },
        {
            label: "Kyrgyz",
            code: "ky"
        },
        {
            label: "Lao",
            code: "lo"
        },
        {
            label: "Latin",
            code: "la"
        },
        {
            label: "Latvian",
            code: "lv"
        },
        {
            label: "Lingala",
            code: "ln"
        },
        {
            label: "Lithuanian",
            code: "lt"
        },
        {
            label: "Luganda",
            code: "lg"
        },
        {
            label: "Luxembourgish",
            code: "lb"
        },
        {
            label: "Macedonian",
            code: "mk"
        },
        {
            label: "Maithili",
            code: "mai"
        },
        {
            label: "Malagasy",
            code: "mg"
        },
        {
            label: "Malay",
            code: "ms"
        },
        {
            label: "Malayalam",
            code: "ml"
        },
        {
            label: "Maltese",
            code: "mt"
        },
        {
            label: "Maori",
            code: "mi"
        },
        {
            label: "Marathi",
            code: "mr"
        },
        {
            label: "Meiteilon",
            code: "mni-Mtei"
        },
        {
            label: "Mizo",
            code: "lus"
        },
        {
            label: "Mongolian",
            code: "mn"
        },
        {
            label: "Mongolian (Traditional)",
            code: "mn-Mong"
        },
        {
            label: "Myanmar",
            code: "my"
        },
        {
            label: "Nepali",
            code: "ne"
        },
        {
            label: "Norwegian",
            code: "no"
        },
        {
            label: "Occitan",
            code: "oc"
        },
        {
            label: "Odia",
            code: "or"
        },
        {
            label: "Oromo",
            code: "om"
        },
        {
            label: "Papiamento",
            code: "pap"
        },
        {
            label: "Pashto",
            code: "ps"
        },
        {
            label: "Persian",
            code: "fa"
        },
        {
            label: "Polish",
            code: "pl"
        },
        {
            label: "Portuguese (Brazilian)",
            code: "pt-BR"
        },
        {
            label: "Portuguese (European)",
            code: "pt-PT"
        },
        {
            label: "Punjabi",
            code: "pa"
        },
        {
            label: "Quechua",
            code: "qu"
        },
        {
            label: "Querétaro Otomi",
            code: "otq"
        },
        {
            label: "Romanian",
            code: "ro"
        },
        {
            label: "Romansh",
            code: "rm"
        },
        {
            label: "Russian",
            code: "ru"
        },
        {
            label: "Samoan",
            code: "sm"
        },
        {
            label: "Sanskrit",
            code: "sa"
        },
        {
            label: "Scots Gaelic",
            code: "gd"
        },
        {
            label: "Sepedi",
            code: "nso"
        },
        {
            label: "Serbian (Cyrillic)",
            code: "sr-Cyrl"
        },
        {
            label: "Serbian (Latin)",
            code: "sr-Latn"
        },
        {
            label: "Sesotho",
            code: "st"
        },
        {
            label: "Setswana",
            code: "tn"
        },
        {
            label: "Shona",
            code: "sn"
        },
        {
            label: "Sindhi",
            code: "sd"
        },
        {
            label: "Sinhala",
            code: "si"
        },
        {
            label: "Slovak",
            code: "sk"
        },
        {
            label: "Slovenian",
            code: "sl"
        },
        {
            label: "Somali",
            code: "so"
        },
        {
            label: "Spanish",
            code: "es"
        },
        {
            label: "Sundanese",
            code: "su"
        },
        {
            label: "Swahili",
            code: "sw"
        },
        {
            label: "Swedish",
            code: "sv"
        },
        {
            label: "Tahitian",
            code: "ty"
        },
        {
            label: "Tajik",
            code: "tg"
        },
        {
            label: "Tamil",
            code: "ta"
        },
        {
            label: "Tatar",
            code: "tt"
        },
        {
            label: "Telugu",
            code: "te"
        },
        {
            label: "Thai",
            code: "th"
        },
        {
            label: "Tibetan",
            code: "bo"
        },
        {
            label: "Tigrinya",
            code: "ti"
        },
        {
            label: "Tongan",
            code: "to"
        },
        {
            label: "Tsonga",
            code: "ts"
        },
        {
            label: "Turkish",
            code: "tr"
        },
        {
            label: "Turkmen",
            code: "tk"
        },
        {
            label: "Twi",
            code: "tw"
        },
        {
            label: "Udmurt",
            code: "udm"
        },
        {
            label: "Ukrainian",
            code: "uk"
        },
        {
            label: "Upper Sorbian",
            code: "hsb"
        },
        {
            label: "Urdu",
            code: "ur"
        },
        {
            label: "Uyghur",
            code: "ug"
        },
        {
            label: "Uzbek",
            code: "uz"
        },
        {
            label: "Vietnamese",
            code: "vi"
        },
        {
            label: "Volapük",
            code: "vo"
        },
        {
            label: "Welsh",
            code: "cy"
        },
        {
            label: "Wolof",
            code: "wo"
        },
        {
            label: "Xhosa",
            code: "xh"
        },
        {
            label: "Yakut",
            code: "sah"
        },
        {
            label: "Yiddish",
            code: "yi"
        },
        {
            label: "Yoruba",
            code: "yo"
        },
        {
            label: "Yucatec Maya",
            code: "yua"
        },
        {
            label: "Zulu",
            code: "zu"
        }
    ]

    property bool isTranslating: false
    property string lastCommandSource: ""
    property string errorMessage: ""
    property string sourceText: ""
    property string translatedText: ""

    function languageIndexForCode(code) {
        for (let i = 0; i < availableLanguages.length; ++i) {
            if (availableLanguages[i].code === code) {
                return i;
            }
        }
        return -1;
    }

    property int sourceLanguageIndex: (function () {
            const index = languageIndexForCode("pt-BR");
            return index >= 0 ? index : 0;
        })()

    property int targetLanguageIndex: (function () {
            const index = languageIndexForCode("en");
            if (index >= 0) {
                return index;
            }
            return availableLanguages.length > 1 ? 1 : (availableLanguages.length ? 0 : -1);
        })()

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
                placeholderText: ""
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
                placeholderText: root.isTranslating ? "..." : ""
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
