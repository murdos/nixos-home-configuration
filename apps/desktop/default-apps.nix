{ lib, ... }:
{
  xdg.mimeApps = {
    enable = true;
    defaultApplications =
      let
        # take from the respective mimetype files
        images = [
          "image/*"
        ];
        urls = [
          "application/xhtml+xml"
          "text/html"
          "x-scheme-handler"
          "x-scheme-handler/http"
          "x-scheme-handler/https"
          "x-scheme-handler/about"
          "x-scheme-handler/unknown"
        ];
        documents = [
          "application/vnd.comicbook-rar"
          "application/vnd.comicbook+zip"
          "application/x-cb7"
          "application/x-cbr"
          "application/x-cbt"
          "application/x-cbz"
          "application/x-ext-cb7"
          "application/x-ext-cbr"
          "application/x-ext-cbt"
          "application/x-ext-cbz"
          "application/x-ext-djv"
          "application/x-ext-djvu"
          "image/vnd.djvu+multipage"
          "application/x-bzdvi"
          "application/x-dvi"
          "application/x-ext-dvi"
          "application/x-gzdvi"
          "application/pdf"
          "application/x-bzpdf"
          "application/x-ext-pdf"
          "application/x-gzpdf"
          "application/x-xzpdf"
          "application/postscript"
          "application/x-bzpostscript"
          "application/x-gzpostscript"
          "application/x-ext-eps"
          "application/x-ext-ps"
          "image/x-bzeps"
          "image/x-eps"
          "image/x-gzeps"
          "image/tiff"
          "application/oxps"
          "application/vnd.ms-xpsdocument"
          "application/illustrator"
        ];
        audioVideo = [
          "application/ogg"
          "application/x-ogg"
          "application/mxf"
          "application/sdp"
          "application/smil"
          "application/x-smil"
          "application/streamingmedia"
          "application/x-streamingmedia"
          "application/x-cue"
          "application/vnd.rn-realmedia"
          "application/vnd.rn-realmedia-vbr"
          "application/x-extension-m4a"
          "application/x-extension-mp4"
          "application/vnd.ms-asf"
          "application/x-matroska"
          "application/x-ogm"
          "application/x-ogm-audio"
          "application/x-ogm-video"
          "application/x-shorten"
          "application/x-mpegurl"
          "application/vnd.apple.mpegurl"
          "audio/*"
          "video/*"
        ];
        compressedArchives = [
          "application/x-7z-compressed"
          "application/zip"
        ];
        writerDocuments = [
          "application/vnd.oasis.opendocument.text"
          "application/vnd.openxmlformats-officedocument.wordprocessingml.document"
        ];
        signal = [
          "x-scheme-handler/sgnl"
          "x-scheme-handler/signalcaptcha"
        ];
      in
      (lib.genAttrs images (_: [ "org.gnome.Loupe.desktop" ]))
      // (lib.genAttrs compressedArchives (_: [ "org.gnome.FileRoller.desktop" ]))
      // (lib.genAttrs urls (_: [ "firefox.desktop" ]))
      // (lib.genAttrs documents (_: [ "org.gnome.Evince.desktop" ]))
      // (lib.genAttrs audioVideo (_: [ "vlc.desktop" ]))
      // (lib.genAttrs writerDocuments (_: [ "writer.desktop" ]))
      // (lib.genAttrs signal (_: [ "signal-desktop.desktop" ]));
  };
}
