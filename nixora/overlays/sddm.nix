final: prev: {
  kdePackages = prev.kdePackages // {
    sddm = prev.kdePackages.sddm.override {
      sddm-unwrapped =
        prev.kdePackages.sddm-unwrapped.overrideAttrs (old: {
          postPatch = (old.postPatch or "") + ''
            substituteInPlace components/2.0/Button.qml \
              --replace-fail \
              'Behavior on color { NumberAnimation { duration: 200 } }' \
              'transitions: Transition { ColorAnimation { duration: 200 } }'
          '';
        });
    };
  };
}
