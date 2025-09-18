import QtQuick
import QtQuick.Controls as QQC2
import org.kde.kirigami as Kirigami

Kirigami.FormLayout {
    id: page

    property alias cfg_autoTranslate: autoTranslate.checked

    QQC2.CheckBox {
        id: autoTranslate
        text: i18n("Translate automatically")
        checked: true
    }
}
