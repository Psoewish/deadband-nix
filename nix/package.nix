{
  fetchFromGitHub,
  lib,
  python3Packages,
  qt6,
  makeWrapper,
}: let
  hidapi-hidraw = python3Packages.hidapi.overrideAttrs (oldAttrs: {
    env =
      (oldAttrs.env or {})
      // {HIDAPI_WITH_HIDRAW = "1";};
  });
in
  python3Packages.buildPythonApplication rec {
    pname = "deadband";
    version = "v0.8.0";
    format = "other";

    src = fetchFromGitHub {
      owner = "broroeror";
      repo = "gamesir-linux-tools";
      rev = version;
      hash = "sha256-opDf9u0fQFDlHt7IWFfsuhkaiBpNjehR/STjbsijpWc=";
    };

    dontWrapQtApps = true;

    nativeBuildInputs = [
      qt6.wrapQtAppsHook
      makeWrapper
    ];

    buildInputs = [
      qt6.qtbase
      qt6.qtdeclarative
      qt6.qtwayland
      python3Packages.pyside6
      hidapi-hidraw
    ];

    pythonImportsCheck = [];

    installPhase = ''
      runHook preInstall

      mkdir -p $out/bin $out/share/deadband $out/lib/udev/rules.d $out/share/applications

      cp -r * $out/share/deadband/

      # Copy all udev rules (handles 70-gamesir.rules, 70-deadband-g502x.rules, etc.)
      find $out/share/deadband -name "*.rules" -exec cp {} $out/lib/udev/rules.d/ \;

      makeWrapper ${python3Packages.python.interpreter} $out/bin/deadband \
        --add-flags "$out/share/deadband/deadband.py" \
        --prefix PYTHONPATH : "$PYTHONPATH" \
        "''${qtWrapperArgs[@]}"

      cat <<EOF > $out/share/applications/deadband.desktop
      [Desktop Entry]
      Name=Deadband
      Comment=Controller & Mouse Configuration Tool
      Exec=$out/bin/deadband
      Icon=input-gaming
      Terminal=false
      Type=Application
      Categories=Settings;HardwareSettings;
      EOF

      runHook postInstall
    '';

    meta = with lib; {
      description = "Configuration utility for GameSir controllers, Logitech G502 X, and other input devices";
      homepage = "https://github.com/broroeror/gamesir-linux-tools";
      license = licenses.mit;
      platforms = platforms.linux;
      mainProgram = "deadband";
    };
  }
