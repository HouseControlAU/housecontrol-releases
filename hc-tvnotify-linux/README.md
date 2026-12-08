# HouseControl TVNotify for Linux - apt repository

Signed apt repository for the `hc-tvnotify` package (the main-TV app for the HouseControl hub's Linux desktop).

- `apt/` - the repository. Suites: `stable` (customers) and `dev` (testing).
- `housecontrol-archive.gpg` - the public signing key (fingerprint `A46E D28C B83E 5378 AECF  70AE 7D26 F443 392E B247`).
- `install.sh` - one-line installer.

```sh
curl -fsSL https://raw.githubusercontent.com/HouseControlAU/housecontrol-releases/main/hc-tvnotify-linux/install.sh | sudo sh
# dev channel:  ... | sudo HC_CHANNEL=dev sh
```

Updates: the package installs a daily timer (`hc-tvnotify-update.timer`) that refreshes only this repository and, in
`auto` mode, installs new versions. Mode and channel live in `/etc/hc-tvnotify/update.conf` and can be changed in the app
(Settings > Updates).
