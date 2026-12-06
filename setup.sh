#!/usr/bin/env bash
set -e
echo "WARNING: This will delete and overwrite all your old configs (i3, polybar, rofi)."
echo "ВНИМАНИЕ: Это удалит и перезапишет все ваши старые конфиги (i3, polybar, rofi)."
printf "Do you want to continue? | Продолжить? [y/N]: "
read -r confirm

case "$confirm" in
    [yY]|[yY][eE][sS]|[дД]|[дД][аА])
        echo "Continuing installation... | Продолжаем установку..."
        ;;
    *)
        echo "Installation aborted. | Установка отменена."
        exit 1
        ;;
esac

echo "For work install this packege: i3 polybar rofi feh fonts-jetbrains-mono"
echo "Для работы скачайте эти пакеты: i3 polybar rofi feh fonts-jetbrains-mono"
cd
mkdir -p ".config/i3" ".config/polybar" ".config/rofi" "Pictures"
echo "Super: 1)Alt 2)Win:"
read -r choice

case "$choice" in
    1)
        SUPER_KEY="Mod1"
        ;;
    2)
        SUPER_KEY="Mod4"
        ;;
    *)
        echo "Super=Win"
        SUPER_KEY="Mod4"
        ;;
esac
echo "set \$mod $SUPER_KEY" > ".config/i3/config"

# --- Конфиг i3 ---
cat << 'EOF' >> ".config/i3/config"
font pango:JetBrainsMono Nerd Font 10

set $bg #181825
set $fg #ffffff
set $accent #3b82f6
set $inactive #24273a

client.focused          $accent   $bg       $fg       $accent   $accent
client.focused_inactive $inactive $bg       $fg       $inactive $inactive
client.unfocused        $inactive $bg       #6c7086   $inactive $inactive
client.urgent           #ef4444   $bg       $fg       #ef4444   #ef4444

default_border pixel 2
default_floating_border pixel 2
gaps inner 10
gaps outer 5

exec_always --no-startup-id killall -q polybar; polybar main &
exec_always --no-startup-id sh -c '[ -f ~/.fehbg ] && ~/.fehbg || feh --bg-fill ~/Pictures/default_wallpaper.jpg'

bindsym $mod+Return exec --no-startup-id i3-sensible-terminal
bindsym $mod+q kill
bindsym $mod+d exec --no-startup-id rofi -show drun
bindsym $mod+Shift+e exec --no-startup-id ~/.config/rofi/powermenu.sh

bindsym $mod+Left focus left
bindsym $mod+Down focus down
bindsym $mod+Up focus up
bindsym $mod+Right focus right
bindsym $mod+h focus left
bindsym $mod+j focus down
bindsym $mod+k focus up
bindsym $mod+l focus right

bindsym $mod+Shift+Left move left
bindsym $mod+Shift+Down move down
bindsym $mod+Shift+Up move up
bindsym $mod+Shift+Right move right

bindsym $mod+v split v
bindsym $mod+b split h
bindsym $mod+f fullscreen toggle
bindsym $mod+Shift+space floating toggle
floating_modifier $mod

set $ws1 "1"
set $ws2 "2"
set $ws3 "3"
set $ws4 "4"
set $ws5 "5"
set $ws6 "6"
set $ws7 "7"
set $ws8 "8"
set $ws9 "9"

bindsym $mod+1 workspace number $ws1
bindsym $mod+2 workspace number $ws2
bindsym $mod+3 workspace number $ws3
bindsym $mod+4 workspace number $ws4
bindsym $mod+5 workspace number $ws5
bindsym $mod+6 workspace number $ws6
bindsym $mod+7 workspace number $ws7
bindsym $mod+8 workspace number $ws8
bindsym $mod+9 workspace number $ws9

bindsym $mod+Shift+1 move container to workspace number $ws1
bindsym $mod+Shift+2 move container to workspace number $ws2
bindsym $mod+Shift+3 move container to workspace number $ws3
bindsym $mod+Shift+4 move container to workspace number $ws4
bindsym $mod+Shift+5 move container to workspace number $ws5
bindsym $mod+Shift+6 move container to workspace number $ws6
bindsym $mod+Shift+7 move container to workspace number $ws7
bindsym $mod+Shift+8 move container to workspace number $ws8
bindsym $mod+Shift+9 move container to workspace number $ws9

bindsym $mod+Shift+c reload
bindsym $mod+Shift+r restart
EOF

# --- Конфиг Polybar ---
cat << 'EOF' > ".config/polybar/config.ini"
[colors]
background = #181825
foreground = #ffffff
accent = #3b82f6
selected = #24273a
muted = #6c7086
red = #ef4444

[bar/main]
width = 100%
height = 32
radius = 0
background = ${colors.background}
foreground = ${colors.foreground}

border-size = 2
border-color = ${colors.accent}

padding-left = 2
padding-right = 2
module-margin = 2

font-0 = "JetBrainsMono Nerd Font:size=10;2"
font-1 = "Symbols Nerd Font:size=11;2"
font-2 = "DejaVu Sans Mono:size=10;2"

modules-left = date
modules-center = xworkspaces
modules-right = pulseaudio battery powermenu

cursor-click = pointer

[module/date]
type = internal/date
interval = 1
date = %H:%M
label = %date%
format-foreground = ${colors.foreground}

[module/xworkspaces]
type = internal/xworkspaces
pin-workspaces = false
enable-click = true
enable-scroll = true

label-active = " %name% "
label-active-background = ${colors.selected}
label-active-foreground = ${colors.foreground}
label-active-underline = ${colors.accent}

label-occupied = " %name% "
label-occupied-foreground = ${colors.foreground}

label-urgent = " %name% "
label-urgent-background = ${colors.red}
label-urgent-foreground = ${colors.background}

label-empty = " %name% "
label-empty-foreground = ${colors.muted}

[module/pulseaudio]
type = internal/pulseaudio
use-ui-max = false
format-volume = <label-volume> 
format-volume-foreground = ${colors.foreground}
label-volume = %percentage%%
label-muted = 0% 
label-muted-foreground = ${colors.muted}

[module/battery]
type = custom/script
exec = if command -v termux-battery-status >/dev/null 2>&1; then termux-battery-status | grep percentage | tr -dc "0-9" | awk '{print $1"% "}'; else cat /sys/class/power_supply/BAT*/capacity 2>/dev/null | head -n1 | awk '{print $1"% "}' || echo "100% "; fi
interval = 30

[module/powermenu]
type = custom/text
format = ""
format-foreground = ${colors.red}
click-left = ~/.config/rofi/powermenu.sh
EOF

# --- Конфиг Rofi ---
cat << 'EOF' > ".config/rofi/config.rasi"
configuration {
    modi: "drun";
    show-icons: true;
    drun-display-format: "{name}";
    display-drun: "Поиск:";
}

* {
    bg: #181825;
    fg: #ffffff;
    accent: #3b82f6;
    selected-bg: #24273a;

    background-color: @bg;
    text-color: @fg;
    font: "JetBrainsMono Nerd Font 11";
}

window {
    width: 320px;
    border: 2px;
    border-color: @accent;
    padding: 0px;
}

mainbox {
    children: [ inputbar, listview ];
}

inputbar {
    children: [ prompt, entry ];
    padding: 10px;
    border: 0px 0px 2px 0px;
    border-color: @accent;
}

prompt {
    text-color: @fg;
    padding: 0px 6px 0px 0px;
}

entry {
    text-color: @fg;
    background-color: transparent;
    placeholder: "";
}

listview {
    lines: 6;
    columns: 1;
    fixed-height: true;
    scrollbar: false;
}

element, element normal.normal, element alternate.normal {
    background-color: @bg;
    text-color: @fg;
    padding: 10px;
    border: 0px 0px 1px 0px;
    border-color: @accent;
    orientation: horizontal;
}

element-text {
    text-color: @fg;
}

element-icon {
    size: 20px;
    padding: 0px 12px 0px 0px;
}

element selected {
    background-color: @selected-bg;
}

element-text selected {
    text-color: @fg;
}
EOF

# --- Меню питания, обоев и тем ---
cat << 'EOF' > ".config/rofi/powermenu.sh"
#!/usr/bin/env bash

change_wall() {
    # Ищем картинки сразу во всех популярных папках, которые существуют
    DIRS=""
    for d in "$HOME/Pictures" "$HOME/Wallpapers" "$HOME/Изображения"; do
        [ -d "$d" ] && DIRS="$DIRS $d"
    done

    selected=$(find $DIRS -maxdepth 2 -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.webp" \) -printf "%f\n" 2>/dev/null | sort -u | rofi -dmenu -p "Обои:" -theme-str "listview { lines: 6; }")
    if [ -n "$selected" ]; then
        full_path=$(find $DIRS -maxdepth 2 -name "$selected" 2>/dev/null | head -n 1)
        feh --bg-fill "$full_path"
    fi
}


change_appearance() {
    mode=$(echo -e "Темный фон\nСветлый фон\nТолько цвет рамки" | rofi -dmenu -p "Тема:" -theme-str "listview { lines: 3; }")
    [ -z "$mode" ] && exit 0

    if [ "$mode" = "Темный фон" ]; then
        BG="#181825"; FG="#ffffff"; SEL="#24273a"; MUTED="#6c7086"
    elif [ "$mode" = "Светлый фон" ]; then
        BG="#eff1f5"; FG="#11111b"; SEL="#dce0e8"; MUTED="#8c8fa1"
    fi

    if [ -n "$BG" ]; then
        sed -i -E "s/background = #[0-9a-fA-F]{6}/background = $BG/g" ~/.config/polybar/config.ini
        sed -i -E "s/foreground = #[0-9a-fA-F]{6}/foreground = $FG/g" ~/.config/polybar/config.ini
        sed -i -E "s/selected = #[0-9a-fA-F]{6}/selected = $SEL/g" ~/.config/polybar/config.ini
        sed -i -E "s/muted = #[0-9a-fA-F]{6}/muted = $MUTED/g" ~/.config/polybar/config.ini

        sed -i -E "s/bg: #[0-9a-fA-F]{6}/bg: $BG/g" ~/.config/rofi/config.rasi
        sed -i -E "s/fg: #[0-9a-fA-F]{6}/fg: $FG/g" ~/.config/rofi/config.rasi
        sed -i -E "s/selected-bg: #[0-9a-fA-F]{6}/selected-bg: $SEL/g" ~/.config/rofi/config.rasi

        sed -i -E "s/set \\\$bg #[0-9a-fA-F]{6}/set \\\$bg $BG/g" ~/.config/i3/config
        sed -i -E "s/set \\\$fg #[0-9a-fA-F]{6}/set \\\$fg $FG/g" ~/.config/i3/config
        sed -i -E "s/set \\\$inactive #[0-9a-fA-F]{6}/set \\\$inactive $SEL/g" ~/.config/i3/config
    fi

    colors="Синий (#3b82f6)\nФиолетовый (#a855f7)\nИзумрудный (#10b981)\nКрасный (#ef4444)\nОранжевый (#f97316)\nСерый (#6c7086)"
    c_chosen=$(echo -e "$colors" | rofi -dmenu -p "Обводка:" -theme-str "listview { lines: 6; }")
    new_hex=$(echo "$c_chosen" | grep -oE "#[0-9a-fA-F]{6}")

    if [ -n "$new_hex" ]; then
        sed -i -E "s/accent = #[0-9a-fA-F]{6}/accent = $new_hex/g" ~/.config/polybar/config.ini
        sed -i -E "s/accent: #[0-9a-fA-F]{6}/accent: $new_hex/g" ~/.config/rofi/config.rasi
        sed -i -E "s/set \\\$accent #[0-9a-fA-F]{6}/set \\\$accent $new_hex/g" ~/.config/i3/config
    fi

    i3-msg reload >/dev/null 2>&1 || true
    killall -q polybar || true
    polybar main &
}

opt_wall="  Сменить обои"
opt_theme="  Сменить цвет и фон"

if [ -d "/data/data/com.termux" ]; then
    opt1="  Закрыть сессию X11"
    opt2="  Перезапустить i3"
    opt3="  Выйти из Termux"
    chosen="$(echo -e "$opt_wall\n$opt_theme\n$opt1\n$opt2\n$opt3" | rofi -dmenu -p "Меню:" -theme-str "listview { lines: 5; }")"
    case "$chosen" in
        "$opt_wall") change_wall ;;
        "$opt_theme") change_appearance ;;
        "$opt1") i3-msg exit || pkill -f "termux.x11" || pkill Xvnc ;;
        "$opt2") i3-msg restart ;;
        "$opt3") pkill -9 -f com.termux ;;
    esac
else
    opt1="  Выключить"
    opt2="  Перезагрузить"
    opt3="  Спящий режим"
    opt4="  Выйти из i3"
    chosen="$(echo -e "$opt_wall\n$opt_theme\n$opt1\n$opt2\n$opt3\n$opt4" | rofi -dmenu -p "Меню:" -theme-str "listview { lines: 6; }")"
    case "$chosen" in
        "$opt_wall") change_wall ;;
        "$opt_theme") change_appearance ;;
        "$opt1") systemctl poweroff ;;
        "$opt2") systemctl reboot ;;
        "$opt3") systemctl suspend ;;
        "$opt4") i3-msg exit ;;
    esac
fi
EOF

chmod +x ".config/rofi/powermenu.sh"
cp ~/My-i3-Rice/default_wallpaper.jpg ~/Pictures/ 2>/dev/null || true

cat << EOF > ~/.fehbg
#!/bin/sh
feh --no-fehbg --bg-fill '$HOME/Pictures/default_wallpaper.jpg'
EOF
chmod +x ~/.fehbg

feh --bg-fill ~/Pictures/default_wallpaper.jpg 2>/dev/null || true

echo " Setup is Finished! To restart i3, press Super+Shift+R"
echo " Настройка завершена! Для перезапуска i3 нажмите Super+Shift+R"
