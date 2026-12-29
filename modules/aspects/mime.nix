{
  den.aspects.mime.homePackages.xdg = {
    mimeApps = {
      enable = true;
      defaultApplications = {
        "application/illustrator" = [ "ai.storyteller.vectorcraft.desktop" ];
        "application/json" = [ "dev.zed.Zed.desktop" ];
        "application/pdf" = [ "ai.storyteller.pdfcraft.desktop" ];
        "application/vnd.adobe.illustrator" = [ "ai.storyteller.vectorcraft.desktop" ];
        "application/vnd.openxmlformats-officedocument.presentationml.presentation" = [ "ai.storyteller.deckcraft.desktop" ];
        "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" = [ "ai.storyteller.gridcraft.desktop" ];
        "application/vnd.openxmlformats-officedocument.wordprocessingml.document" = [ "ai.storyteller.wordcraft.desktop" ];
        "application/x-extension-htm" = [ "dev.zed.Zed.desktop" ];
        "application/x-extension-html" = [ "dev.zed.Zed.desktop" ];
        "application/x-extension-shtml" = [ "dev.zed.Zed.desktop" ];
        "application/x-extension-xhtml" = [ "dev.zed.Zed.desktop" ];
        "application/xhtml+xml" = [ "dev.zed.Zed.desktop" ];
        "audio/mpeg" = [ "vlc.desktop" ];
        "image/svg+xml" = [ "ai.storyteller.vectorcraft.desktop" ];
        "image/vnd.adobe.photoshop" = [ "ai.storyteller.photocraft.desktop" ];
        "text/html" = [ "dev.zed.Zed.desktop" ];
        "text/javascript" = [ "dev.zed.Zed.desktop" ];
        "text/plain" = [ "dev.zed.Zed.desktop" ];
        "text/x-shellscript" = [ "dev.zed.Zed.desktop" ];
        "video/mp4" = [ "zen-beta.desktop" ];
        "x-scheme-handler/chrome" = [ "zen-beta.desktop" ];
        "x-scheme-handler/http" = [ "zen-beta.desktop" ];
        "x-scheme-handler/https" = [ "zen-beta.desktop" ];
      };
    };

    desktopEntries = {
      "org.kde.dolphin" = {
        name = "Archivos";
        genericName = "Gestor de Archivos";
        exec = "dolphin %u";
        icon = "org.kde.dolphin";
        type = "Application";
        comment = "Gestión de archivos";
        categories = [
          "Qt"
          "KDE"
          "System"
          "FileTools"
          "FileManager"
        ];
        settings.Keywords =
          "archivos;gestión de archivos;administración de archivos;exploración de archivos;"
          + "samba;recursos compartidos de red;gestor de archivos;administrador de archivos;"
          + "explorador;buscador;";
      };

      "org.kde.krdc" = {
        name = "Escritorio Remoto";
        genericName = "Cliente de escritorio remoto";
        exec = "krdc -qwindowtitle %c %u";
        icon = "krdc";
        type = "Application";
        comment = "Conectar con RDP o VNC a otro equipo";
        mimeType = [
          "x-scheme-handler/vnc"
          "x-scheme-handler/rdp"
          "application/x-krdc"
        ];
        categories = [
          "Qt"
          "KDE"
          "Network"
          "RemoteAccess"
        ];
      };

      "org.kde.kcalc" = {
        name = "Calc";
        genericName = "Calc";
        exec = "kcalc";
        icon = "accessories-calculator";
        type = "Application";
        comment = "Calculadora que ofrece numerosas funciones matemáticas";
        categories = [
          "Qt"
          "KDE"
          "Utility"
          "Calculator"
        ];
      };

      "org.kde.kcharselect" = {
        name = "Mapa de Caracteres";
        genericName = "Mapa de Caracteres";
        exec = "kcharselect --qwindowtitle %c";
        icon = "accessories-character-map";
        type = "Application";
        comment = "Explorar todos los caracteres unicode";
        categories = [
          "Qt"
          "KDE"
          "Utility"
        ];
      };

      "org.kde.kcolorchooser" = {
        name = "Selector de Color";
        genericName = "Selector de Color";
        exec = "kcolorchooser";
        icon = "kcolorchooser";
        type = "Application";
        comment = "Selector de colores y editor de paleta";
        categories = [
          "Qt"
          "KDE"
          "Graphics"
        ];
      };

      "kitty" = {
        name = "Terminal";
        genericName = "Terminal";
        exec = "kitty";
        icon = "kitty";
        type = "Application";
        comment = "Terminal basado en GPU";
        terminal = false;
        /*
          "X-TerminalArgExec" = "--";
          "X-TerminalArgTitle" = "--title";
          "X-TerminalArgAppId" = "--class";
          "X-TerminalArgDir" = "--working-directory";
          "X-TerminalArgHold" = "--hold";
        */
        categories = [
          "System"
          "TerminalEmulator"
        ];
      };
      "vlc" = {
        name = "VLC";
        genericName = "VLC";
        comment = "Lea, capture, emita sus transmisiones multimedia";
        terminal = false;
        icon = "vlc";
        exec = "vlc --started-from-file %U";
        categories = [
          "AudioVideo"
          "Player"
          "Recorder"
        ];
        settings.Keywords = "Player;Capture;DVD;Audio;Video;Server;Broadcast;";
        # mimeType = "application/ogg;application/x-ogg;audio/ogg;audio/vorbis;audio/x-vorbis;audio/x-vorbis+ogg;video/ogg;video/x-ogm;video/x-ogm+ogg;video/x-theora+ogg;video/x-theora;audio/x-speex;audio/opus;application/x-flac;audio/flac;audio/x-flac;audio/x-ms-asf;audio/x-ms-asx;audio/x-ms-wax;audio/x-ms-wma;video/x-ms-asf;video/x-ms-asf-plugin;video/x-ms-asx;video/x-ms-wm;video/x-ms-wmv;video/x-ms-wmx;video/x-ms-wvx;video/x-msvideo;audio/x-pn-windows-acm;video/divx;video/msvideo;video/vnd.divx;video/avi;video/x-avi;application/vnd.rn-realmedia;application/vnd.rn-realmedia-vbr;audio/vnd.rn-realaudio;audio/x-pn-realaudio;audio/x-pn-realaudio-plugin;audio/x-real-audio;audio/x-realaudio;video/vnd.rn-realvideo;audio/mpeg;audio/mpg;audio/mp1;audio/mp2;audio/mp3;audio/x-mp1;audio/x-mp2;audio/x-mp3;audio/x-mpeg;audio/x-mpg;video/mp2t;video/mpeg;video/mpeg-system;video/x-mpeg;video/x-mpeg2;video/x-mpeg-system;application/mpeg4-iod;application/mpeg4-muxcodetable;application/x-extension-m4a;application/x-extension-mp4;audio/aac;audio/m4a;audio/mp4;audio/x-m4a;audio/x-aac;video/mp4;video/mp4v-es;video/x-m4v;application/x-quicktime-media-link;application/x-quicktimeplayer;video/quicktime;application/x-matroska;audio/x-matroska;video/x-matroska;video/webm;audio/webm;audio/3gpp;audio/3gpp2;audio/AMR;audio/AMR-WB;video/3gp;video/3gpp;video/3gpp2;x-scheme-handler/mms;x-scheme-handler/mmsh;x-scheme-handler/rtsp;x-scheme-handler/rtp;x-scheme-handler/rtmp;x-scheme-handler/icy;x-scheme-handler/icyx;application/x-cd-image;x-content/video-vcd;x-content/video-svcd;x-content/video-dvd;x-content/audio-cdda;x-content/audio-player;application/ram;application/xspf+xml;audio/mpegurl;audio/x-mpegurl;audio/scpls;audio/x-scpls;text/google-video-pointer;text/x-google-video-pointer;video/vnd.mpegurl;application/vnd.apple.mpegurl;application/vnd.ms-asf;application/vnd.ms-wpl;application/sdp;audio/dv;video/dv;audio/x-aiff;audio/x-pn-aiff;video/x-anim;video/x-nsv;video/fli;video/flv;video/x-flc;video/x-fli;video/x-flv;audio/wav;audio/x-pn-au;audio/x-pn-wav;audio/x-wav;audio/x-adpcm;audio/ac3;audio/eac3;audio/vnd.dts;audio/vnd.dts.hd;audio/vnd.dolby.heaac.1;audio/vnd.dolby.heaac.2;audio/vnd.dolby.mlp;audio/basic;audio/midi;audio/x-ape;audio/x-gsm;audio/x-musepack;audio/x-tta;audio/x-wavpack;audio/x-shorten;application/x-shockwave-flash;application/x-flash-video;misc/ultravox;image/vnd.rn-realpix;audio/x-it;audio/x-mod;audio/x-s3m;audio/x-xm;application/mxf;";
      };
      "virt-manager" = {
        name = "Máquinas Virtuales";
        genericName = "Máquinas Virtuales";
        exec = "virt-manager";
        icon = "virt-manager";
        type = "Application";
        terminal = false;
        comment = "Gestione máquinas virtuales";
        categories = [
          "System"
          "Emulator"
          "GTK"
        ];
        settings.Keywords = "virtualization;libvirt;vm;vmm;qemu;xen;lxc;kvm;";
      };
      "zen-beta" = {
        name = "Zen";
        icon = "zen-browser";
        genericName = "Web Browser";
        exec = "zen-beta --name zen-beta %U ";
        type = "Application";
        terminal = false;
        comment = "Gestione máquinas virtuales";
        categories = [
          "Network"
          "WebBrowser"
        ];
        mimeType = [
          "video/png"
          "video/jpg"
          "video/mp4"
        ];
      };
    };
  };
}
