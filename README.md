# My-i3-Rice
Мой рабочий стол на i3, polybar и rofi. В нем есть маленькая кастомизация цветовой схемы и обоев без ручного изменения конфига.
![Скриншот](picture2.png)
## Установка

1. Установите зависимости i3 polybar rofi feh fonts-jetbrains-mono(пример для Arch Linux):
```bash
sudo pacman -S i3-wm polybar rofi feh ttf-jetbrains-mono
```

2. Склонируйте репозиторий и запустите установку:
```bash
git clone https://github.com/StormKot/My-i3-Rice.git
cd My-i3-Rice
bash setup.sh
```

> [!CAUTION]
> **ВНИМАНИЕ!** Ваши текущие настройки (`i3`, `polybar`, `rofi`) будут перезаписаны! Сделайте резервную копию перед запуском скрипта.
