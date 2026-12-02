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
