#!/bin/bash
# Zero Trace OS — Clean Mullvad Browser stale lock files from previous session
PROFILE="/opt/mullvad-browser/Browser/TorBrowser/Data/Browser/profile.default"
rm -f "${PROFILE}/lock"
rm -f "${PROFILE}/.parentlock"
