-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/configuring/core/environment-variables/

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Qt theming: Qt6 -> qt6ct, Qt5 -> qt5ct (semantically separated list)
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct;qt5ct")