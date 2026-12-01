# Craft app CLIs

- To update all 14 ArtCraft `*craft-cli` tools (cadcraft, photocraft, soundcraft, texturecraft, …), run `bash ~/.local/share/artcraft-cli/update.sh <empty-download-dir>` (use the scratchpad for the download dir). It installs each `storytold/<app>` latest GitHub release, checks SHA256 and Apple notarization, and stops at the first failure. To resume, run a copy of the script with the `APPS=(...)` line cut down to the apps that are left.
- Craft tools that are already running keep the old binaries until the app restarts or a new session starts. Tell the user after updating.
