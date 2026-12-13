-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/configuring/core/environment-variables/

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Qt theming: Qt6 -> qt6ct. Qt no acepta listas separadas por ';' en
-- QT_QPA_PLATFORMTHEME, asi que Qt5 se queda sin platform theme y usa
-- el estilo Kvantum forzado (paleta oscura). OpenSCAD (Qt5) ademas
-- arranca con qt5ct mediante su .desktop en .local/share/applications.
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("QT_STYLE_OVERRIDE", "kvantum")
