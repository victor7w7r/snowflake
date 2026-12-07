{
  den.aspects.main-mac.postexec.darwin.system.activationScripts.postActivation.text = ''
    set +e
    set -x

    run_timeout() {
      "$@" < /dev/null > /dev/null 2>&1 &
      local pid=$!
      ( sleep 10; kill -9 $pid 2>/dev/null ) &
      wait $pid 2>/dev/null
    }

    #if mdutil -s / 2>/dev/null | grep -q "enabled"; then
      #run_timeout mdutil -i off /
    #fi

    chflags nohidden "$U/Library"
    chflags nohidden /Volumes

    launchctl bootout system/com.apple.metadata.mds 2>/dev/null || true
    launchctl disable system/com.apple.metadata.mds 2>/dev/null || true

    pmset -a hibernatemode 0 2>/dev/null || true
    pmset -a powernap 0

    /System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u

    pb() { sudo -u victor7w7r /usr/libexec/PlistBuddy -c "$1" "$FINDER" || true; }

    pb "Set :DesktopViewSettings:IconViewSettings:iconSize 32"
    pb "Set :FK_StandardViewSettings:IconViewSettings:iconSize 64"
    pb "Set :StandardViewSettings:IconViewSettings:iconSize 64"
    pb "Set :DesktopViewSettings:IconViewSettings:gridSpacing 54"
    pb "Set :FK_StandardViewSettings:IconViewSettings:gridSpacing 54"
    pb "Set :StandardViewSettings:IconViewSettings:gridSpacing 54"
    pb "Set :DesktopViewSettings:IconViewSettings:showItemInfo false"
    pb "Set :FK_StandardViewSettings:IconViewSettings:showItemInfo false"
    pb "Set :StandardViewSettings:IconViewSettings:showItemInfo false"
    pb "Set :DesktopViewSettings:IconViewSettings:labelOnBottom false"
    pb "Set :DesktopViewSettings:IconViewSettings:arrangeBy kind"
    pb "Set :FK_StandardViewSettings:IconViewSettings:arrangeBy kind"
    pb "Set :StandardViewSettings:IconViewSettings:arrangeBy kind"

    defaults write com.apple.print.PrintingPrefs "Quit When Finished" -bool true
    defaults write /Library/Preferences/com.apple.loginwindow.plist SHOWFULLNAME -bool true
    defaults write /Library/Preferences/com.apple.loginwindow DesktopPicture ""
    defaults write /Library/Preferences/com.apple.driver.AppleIRController DeviceEnabled -int 0
    defaults write /System/Library/LaunchDaemons/com.apple.mDNSResponder.plist ProgramArguments -array-add "-NoMulticastAdvertisements"

    qlmanage -r
    killall cfprefsd

    for val in \
      com.apple.telnetd com.apple.tftpd com.apple.ftp-proxy com.apple.analyticsd \
      com.apple.amp.mediasharingd com.apple.mediaanalysisd com.apple.mediaremoteagent \
      com.apple.photoanalysisd com.apple.java.InstallOnDemand com.apple.voicememod \
      com.apple.geod com.apple.locate com.apple.locationd com.apple.netbiosd \
      com.apple.recentsd com.apple.suggestd com.apple.spindump \
      com.apple.metadata.mds.spindump com.apple.ReportPanic com.apple.ReportCrash \
      com.apple.ReportCrash.Self com.apple.DiagnosticReportCleanup
    do
      launchctl disable "system/$val"
    done

    /System/Library/CoreServices/RemoteManagement/ARDAgent.app/Contents/Resources/kickstart -deactivate -stop

    sudo -u victor7w7r bash -c '
    #xcodebuild -license
    #xcrun simctl delete unavailable

    if ! _=$(/usr/sbin/DevToolsSecurity -status | grep -Fx "Developer mode is currently enabled." > /dev/null); then
      printf >&2 "enabling developer mode...\n"
      /usr/sbin/DevToolsSecurity -enable
    fi

    echo "d *" | mailx > /dev/null 2>&1 || true
    defaults -currentHost write com.apple.screensaver idleTime -int 0

    launchctl unload -w /System/Library/LaunchDaemons/com.apple.metadata.mds.plist 2> /dev/null
    launchctl unload -w /System/Library/LaunchAgents/com.apple.notificationcenterui.plist 2> /dev/null
    launchctl unload -w /System/Library/LaunchAgents/com.apple.rcd.plist 2> /dev/null
    '
  '';
}
