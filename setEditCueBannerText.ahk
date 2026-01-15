#Requires AutoHotkey v1.1.0+
;==============================================================
; setEditCueBannerText — Sets an Edit control's cue banner (placeholder) text
;
; GitHub: https://github.com/SevenKeyboard/set-edit-cue-banner-text
; Author: SevenKeyboard Ltd. (2026)
; License: The Unlicense
;==============================================================
class VersionManager_setEditCueBannerText
{
    static _ := VersionManager_setEditCueBannerText._init()
    _init()    {
        global
        SETEDITCUEBANNERTEXT_VERSION := "1.0.0"
    }
}
setEditCueBannerText(hEdit, cueText := "", showWhenFocused := false)    {
    static EM_SETCUEBANNER := (0x1500 + 1)
    return dllCall("User32.dll\SendMessageW", "Ptr",hEdit, "UInt",EM_SETCUEBANNER, "UPtr",showWhenFocused, "WStr",cueText, "Ptr")
}