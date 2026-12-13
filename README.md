# Dotfiles

Configuración personal de Arch Linux + Hyprland gestionada con GNU Stow.
Cada directorio de primer nivel es un paquete que replica la estructura de `$HOME`.

Repositorio: <https://github.com/rivet92/dotfiles>

## Capturas

<p align="center">
  <img src="assets/screenshots/hyprland-desktop.png" width="48%" alt="Escritorio Hyprland">
  <img src="assets/screenshots/rofi-drun.png" width="48%" alt="Lanzador rofi">
</p>

## Uso

```bash
git clone https://github.com/rivet92/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
```

```bash
make check    # simula los enlaces sin cambiar nada
make stow     # crea los enlaces en $HOME
make restow   # rehace los enlaces
make unstow   # elimina los enlaces
make list     # lista los paquetes
make help     # muestra la ayuda
```

Si ya existen archivos en `$HOME`, Stow no los sobrescribe: retíralos
o usa `make adopt` (equivale a `stow --adopt`). Después revisa `git diff`
y commitea los cambios que quieras conservar.

## Paquetes

| Paquete | Contenido |
| --- | --- |
| `bin` | Scripts propios en `~/.local/bin` |
| `bottom` | Monitor de sistema |
| `fastfetch` | Información del sistema |
| `fish` | Shell y prompt |
| `foot` | Terminal |
| `gtk` | Configuración GTK 3 / GTK 4 |
| `hypr` | Hyprland, hyprlock y hyprpaper |
| `mako` | Notificaciones |
| `nwg-look` | Preferencias de GTK |
| `opencode` | Configuración de OpenCode |
| `qt` | Tema de Qt: `qt5ct`, `qt6ct`, Kvantum y override de OpenSCAD |
| `rofi` | Lanzador |
| `thefuck` | Corrector de comandos |
| `vscode` | Visual Studio Code |
| `wallpapers` | Fondos de pantalla |
| `waybar` | Barra de estado |
| `xdg-desktop-portal` | Portales XDG |
| `xdg-user-dirs` | Directorios de usuario |
| `xsettingsd` | Ajustes XSETTINGS |

## Apariencia (GTK + Qt)

Las aplicaciones GTK y Qt comparten el mismo lenguaje visual:

| Parte | Configuración |
| --- | --- |
| Tema GTK | `Adapta-Nokto-Eta` |
| Iconos | `Papirus-Dark` |
| Fuente | `Adwaita Sans 10` |
| Tema Qt | `KvAdaptaDark` (Kvantum), variante oscura de Adapta |
| Estilo Qt | `kvantum` en `qt5ct` y `qt6ct` |
| Variable | `QT_QPA_PLATFORMTHEME=qt6ct` y `QT_STYLE_OVERRIDE=kvantum` (en `hypr/…/envvars.lua`) |

Qt no admite listas separadas por `;` en `QT_QPA_PLATFORMTHEME`, así que:

- **Qt 6** usa el platform theme `qt6ct` (variable global).
- **Qt 5** se queda sin platform theme global; `QT_STYLE_OVERRIDE=kvantum`
  fuerza el estilo y su paleta oscura para esas apps.
- **OpenSCAD** (Qt 5) arranca con `qt5ct` y estilo `Fusion` mediante
  `qt/.local/share/applications/openscad.desktop`, usando la paleta oscura
  `qt/.config/qt5ct/colors/adapta.conf`. Se usa Fusion en lugar de Kvantum
  porque las entradas de menú de Kvantum son tan altas que el menú *Editar*
  se salía de la pantalla (1280×800 lógicos) y *Preferencias* quedaba
  inaccesible.

Ambos leen el tema de Kvantum definido en `qt/.config/Kvantum/kvantum.kvconfig`.
Las variables solo afectan a procesos nuevos: reinicia la sesión de Hyprland
tras cambiarlas.

Paquetes necesarios en Arch:

```bash
sudo pacman -S stow qt5ct qt6ct kvantum kvantum-qt5 \
  adapta-gtk-theme papirus-icon-theme adwaita-fonts nwg-look
```

> **Stow y apps que reescriben su configuración:** `qt6ct`, `qt5ct` y
> `nwg-look` guardan su `.conf` desde la GUI y pueden sustituir el enlace
> simbólico por un archivo real. Si `make check` avisa de conflictos, vuelve a
> ejecutar `make stow` o usa `make adopt` para quedarte con los cambios.
