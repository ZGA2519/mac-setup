#!/usr/bin/env bash
# macOS preferences captured on 2026-12-01. Re-apply with: bash inventory/macos-defaults.sh
set -u
defaults write NSGlobalDomain AppleInterfaceStyle -string "Dark"   # dark mode
defaults write NSGlobalDomain com.apple.trackpad.scaling -float 0.875
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true   # tap to click
defaults write com.apple.AppleMultitouchTrackpad TrackpadThreeFingerDrag -bool true
defaults write com.apple.dock tilesize -int 36
defaults write com.apple.dock show-recents -bool false
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"   # list view
defaults write com.apple.screencapture location -string "~/Downloads"
killall Dock Finder SystemUIServer 2>/dev/null || true

# Dock apps, left to right (set manually or with dockutil):
#   Safari
#   Ghostty
#   VSCodium
#   Claude
#   Discord
#   System Settings
#   ArtCraft Launcher
