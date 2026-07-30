import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami
import "languages.js" as Languages

Kirigami.FormLayout {
    id: page

    property alias cfg_autoTranslate: autoTranslate.checked
    property alias cfg_autoTranslateDelay: autoTranslateDelay.value
    property string cfg_nativeLanguage: ""
    property string cfg_favoriteLanguage: ""

    function syncCombo(combo, code) {
        const idx = Languages.indexFor(code);
        combo.currentIndex = idx >= 0 ? idx + 1 : 0;
    }

    onCfg_nativeLanguageChanged: syncCombo(nativeLanguageCombo, cfg_nativeLanguage)
    onCfg_favoriteLanguageChanged: syncCombo(favoriteLanguageCombo, cfg_favoriteLanguage)

    Component.onCompleted: {
        syncCombo(nativeLanguageCombo, cfg_nativeLanguage);
        syncCombo(favoriteLanguageCombo, cfg_favoriteLanguage);
    }

    QQC2.CheckBox {
        id: autoTranslate
        text: i18n("Translate automatically")
        checked: true
    }

    QQC2.SpinBox {
        id: autoTranslateDelay
        Kirigami.FormData.label: i18n("Auto translate delay (ms):")
        from: 500
        to: 3000
        stepSize: 250
        value: 500
        enabled: autoTranslate.checked

        textFromValue: function (value, locale) {
            return Number(value).toLocaleString(locale, 'f', 0) + " ms";
        }

        valueFromText: function (text, locale) {
            return Number.fromLocaleString(locale, text.replace(" ms", ""));
        }
    }

    QQC2.Label {
        Kirigami.FormData.isSection: true
        text: i18n("When both languages are set and the source is \"Auto\", the target language is chosen automatically: texts in your native language are translated to your favorite language; everything else is translated to your native language.")
        wrapMode: Text.WordWrap
        Layout.fillWidth: true
        font: Kirigami.Theme.smallFont
    }

    QQC2.ComboBox {
        id: nativeLanguageCombo
        Kirigami.FormData.label: i18n("Native language:")
        model: [{ "label": i18n("None"), "code": "" }].concat(Languages.all())
        textRole: "label"
        onActivated: page.cfg_nativeLanguage = currentIndex > 0 ? Languages.all()[currentIndex - 1].code : ""
    }

    QQC2.ComboBox {
        id: favoriteLanguageCombo
        Kirigami.FormData.label: i18n("Favorite target language:")
        model: [{ "label": i18n("None"), "code": "" }].concat(Languages.all())
        textRole: "label"
        onActivated: page.cfg_favoriteLanguage = currentIndex > 0 ? Languages.all()[currentIndex - 1].code : ""
    }
}
