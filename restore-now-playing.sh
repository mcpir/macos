#!/bin/bash

sudo mkdir -p /Library/Preferences/FeatureFlags/Domain

sudo defaults write /Library/Preferences/FeatureFlags/Domain/ControlCenter AVLiveActivity -dict Enabled -bool false

sudo defaults write /Library/Preferences/FeatureFlags/Domain/MenuBar LiveActivitiesQFA -dict Enabled -bool false

defaults -currentHost write com.apple.controlcenter NowPlaying -int 2

killall ControlCenter

printf '\nRestart your Mac to apply the changes. A reboot is required.\n'
