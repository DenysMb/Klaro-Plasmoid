import QtQuick
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami

Kirigami.FormLayout {
    id: page

    property alias cfg_autoTranslate: autoTranslate.checked
    property alias cfg_autoTranslateDelay: autoTranslateDelay.value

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
}
