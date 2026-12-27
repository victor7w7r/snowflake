{
  den.aspects.hardware.android = {
    os = { pkgs, ... }: {
      environment.systemPackages = with pkgs; [
        android-tools
        payload-dumper-go
        scrcpy
        spytrap-adb
      ];
    };

    nixos = { pkgs, self', ... }: {
      services.udev.extraRules =
        {
          xiaomi = "2717";
          oneplus = "18d1";
        }
        |> (vendors: ''
          SUBSYSTEM=="usb", ATTR{idVendor}=="${vendors.xiaomi}", ATTR{idProduct}=="ff40", SYMLINK+="android_adb"
          SUBSYSTEM=="usb", ATTR{idVendor}=="${vendors.xiaomi}", ATTR{idProduct}=="ff40", SYMLINK+="android_fastboot"
          SUBSYSTEM=="usb", ATTR{idVendor}=="${vendors.oneplus}", ATTR{idProduct}=="d00d", SYMLINK+="android_adb"
          SUBSYSTEM=="usb", ATTR{idVendor}=="${vendors.oneplus}", ATTR{idProduct}=="d00d", SYMLINK+="android_fastboot"
        '');

      environment.systemPackages =
        with pkgs;
        with self'.packages;
        [
          (python3.withPackages (ps: with ps; [ adb-shell ]))
          app-manager
          audiosource
          go-mtpfs
          logcat-color3
          qtscrcpy
          universal-android-debloater
        ];
    };
  };
}
