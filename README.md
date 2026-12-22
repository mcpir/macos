# Restore Now Playing on macOS 27.3

Restore the classic **Now Playing** menu bar item by disabling the newer media Live Activity and applying the Now Playing preference.

Reported working by the author on macOS 27.3 after restarting. Compatibility with other versions is not confirmed.

> **Important:** You must restart your Mac after applying the changes. Administrator privileges are required for some commands. Review the script before running it.

## Quick start

Open Terminal and run:

```bash
curl -fL -o restore-now-playing.sh https://raw.githubusercontent.com/mcpir/macos/main/restore-now-playing.sh && chmod +x restore-now-playing.sh && ./restore-now-playing.sh
```

Enter your administrator password if prompted. **Restart your Mac.**

You can also download the [shell script](restore-now-playing.sh) manually, open Terminal in its folder and run:

```bash
chmod +x restore-now-playing.sh
./restore-now-playing.sh
```

Alternatively, run `bash restore-now-playing.sh` without changing the executable permission. Run as your normal logged-in user, not with `sudo bash`.

## Run the commands directly

Copy and paste this block into Terminal:

```bash
sudo mkdir -p /Library/Preferences/FeatureFlags/Domain

sudo defaults write /Library/Preferences/FeatureFlags/Domain/ControlCenter AVLiveActivity -dict Enabled -bool false

sudo defaults write /Library/Preferences/FeatureFlags/Domain/MenuBar LiveActivitiesQFA -dict Enabled -bool false

defaults -currentHost write com.apple.controlcenter NowPlaying -int 2

killall ControlCenter
```

**Restart your Mac.** Restarting Control Center alone may not be sufficient.

## Revert to system defaults

If these preferences were not customized before running the script, remove the overrides with:

```bash
sudo defaults delete /Library/Preferences/FeatureFlags/Domain/ControlCenter AVLiveActivity
sudo defaults delete /Library/Preferences/FeatureFlags/Domain/MenuBar LiveActivitiesQFA
defaults -currentHost delete com.apple.controlcenter NowPlaying
killall ControlCenter
```

Restart your Mac again. This removes the specified overrides; it does not restore any pre-existing custom values. The rollback has not been tested.

---

## Инструкция на русском

Скрипт возвращает классический пункт «Сейчас воспроизводится» (Now Playing) в строке меню macOS 27.3. Автор подтвердил работу после перезагрузки. Совместимость с другими версиями не подтверждена.

1. Откройте Терминал.
2. Скопируйте команду из раздела **Quick start** или весь блок из **Run the commands directly**.
3. При необходимости введите пароль администратора.
4. **Обязательно перезагрузите Mac.**

Если скачали файл `restore-now-playing.sh` вручную, перейдите в папку с файлом и выполните `chmod +x restore-now-playing.sh`, затем `./restore-now-playing.sh`. При запуске через `bash restore-now-playing.sh` команда `chmod +x` не требуется.

Для сброса изменённых параметров к системным значениям используйте раздел **Revert to system defaults**, если ранее не задавали собственные значения этих параметров. После сброса также потребуется перезагрузка.
