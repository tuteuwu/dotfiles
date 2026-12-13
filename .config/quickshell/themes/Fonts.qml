pragma Singleton

import Quickshell

Singleton {
    property string text: "IBM Plex Mono"
    property string arab: "IBM Plex Sans Arabic"
    property string beauty: "Courgette"
    property string mono: "IBM Plex Mono"
    property string symbols: "Symbols Nerd Font Mono"
    

    property int size0: 10
    property int size1: 12
    property int size2: 16

    function toArabicNumerals(text) {
        return String(text).replace(/[0-9]/g,
            function(match) {
                return "٠١٢٣٤٥٦٧٨٩"[Number(match)]
            }
        )
    }
}