# Setup


### Stable Config
```
export SETUP_DOWNLOAD_URL="https://raw.githubusercontent.com/zyoNoob/setup/refs/heads/main/setup.sh" && \
wget -qO /tmp/setup.sh $SETUP_DOWNLOAD_URL && \
bash /tmp/setup.sh && \
rm /tmp/setup.sh
```
### Dev Config
```
export SETUP_DOWNLOAD_URL="https://raw.githubusercontent.com/zyoNoob/setup/refs/heads/dev/setup.sh" && \
wget -qO /tmp/setup.sh $SETUP_DOWNLOAD_URL && \
bash /tmp/setup.sh && \
rm /tmp/setup.sh
```

### Forcing the server or desktop path

By default the script decides which path to take by looking for desktop
metapackages, display managers and DE session packages. Set `SETUP_PROFILE` to
skip detection entirely:

```
SETUP_PROFILE=server bash /tmp/setup.sh     # core packages only, no GUI
SETUP_PROFILE=desktop bash /tmp/setup.sh    # include i3, polybar, flatpak apps
```

Worth setting explicitly on a headless machine that has a GPU driver installed.
`nvidia-driver` pulls in `xserver-xorg-core` as a dependency, and enough of an X
stack on disk can otherwise make a server look like a desktop.

### Choosing the Discord client

On desktop installs the script asks whether to install
[Vesktop](https://github.com/Vencord/Vesktop) (default) or the official Discord
client, both from their upstream `.deb`. Set `SETUP_DISCORD_CLIENT` to skip the
prompt:

```
SETUP_DISCORD_CLIENT=vesktop bash /tmp/setup.sh
SETUP_DISCORD_CLIENT=discord bash /tmp/setup.sh
```

`Alt+D` in i3 toggles whichever one is installed (Vesktop wins if both are).
`update.sh` reinstalls the `.deb` when a newer release is out.

The [AppleMusicDRP](https://github.com/zyoNoob/AppleMusicDRP) plugin (Apple Music rich presence and
player controls, reading [Sidra](https://github.com/wimpysworld/sidra) on Linux) is installed into
the chosen client by its own installer. It adds to the client's Vencord rather than replacing it, and
`update.sh` reruns it to repair or update. Enable it in Settings → Vencord → Plugins.
