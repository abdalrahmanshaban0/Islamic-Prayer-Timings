import QtQuick
import qs.Modules.Plugins

PluginSettings {
    pluginId: "islamicPrayerTimings"

    ToggleSetting {
        settingKey: "showSeconds"
        label: "Show seconds in the bar"
        defaultValue: false
    }

    StringSetting {
        settingKey: "latitude"
        label: "Latitude"
        description: "Set both coordinates, or leave both empty to use the config file"
        placeholder: "30.0444"
    }

    StringSetting {
        settingKey: "longitude"
        label: "Longitude"
        placeholder: "31.2357"
    }

    StringSetting {
        settingKey: "binary"
        label: "Program path"
        description: "Leave empty if islamic-prayer-timings is in PATH"
        placeholder: "islamic-prayer-timings"
    }
}
