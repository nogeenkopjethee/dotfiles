#!/bin/bash

#Dock settings

# Set macOS Dock autohide to pop up instantly.
defaults write com.apple.dock "autohide-delay" -float "0"
# Reset this value
# defaults delete com.apple.dock "autohide-delay"

# Set macOS dock autohide animation to off
#defaults write com.apple.dock "autohide-time-modifier" -float "0"
# Set macOS dock autohide animation to half
defaults write com.apple.dock "autohide-time-modifier" -float "0.25"
# Reset this value
#defaults delete com.apple.dock "autohide-time-modifier"

killall Dock

# Control Center / Menu Bar settings

# Reduce spacing for the right side of the menu bar
# Note: I like the spacing on 6.
defaults -currentHost write -globalDomain NSStatusItemSpacing -int 6
defaults -currentHost write -globalDomain NSStatusItemSelectionPadding -int 6
# Reset this value
# defaults -currentHost delete -globalDomain NSStatusItemSpacing
# defaults -currentHost delete -globalDomain NSStatusItemSelectionPadding

killall ControlCenter

# Finder settings (no longer needed in macOS 27)
# Thanks to https://old.reddit.com/r/MacOS/comments/1ulpej5/modify_window_appearance_in_macos_tahoe_using/
# Disable the floating sidebar
#defaults write -g NSSplitViewItemSidebarDefaultsToFloatingAppearance -bool false
# Reset this value
#defaults delete -g NSSplitViewItemSidebarDefaultsToFloatingAppearance

# Change the corner radius (to something similar to how it was in Sequoia
#defaults write -g NSConvolutionOverride1 -float 10
# Reset this value
# defaults delete -g NSConvolutionOverride1

# killall Finder
#

# Disable window screenshot drop shadows
defaults write com.apple.screencapture "disable-shadow" -bool "true"
# Reset this value
#defaults delete com.apple.screencapture "disable-shadow"
