{
  stdenv,
  makeWrapper,
  ruby,
  bundlerEnv,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "pdf-fdf";
  version = "0.1.0";
  src = ./.;

  nativeBuildInputs = [
    makeWrapper
  ];

  buildInputs = [
    ruby
  ];

  buildPhase = ''
    gem build
  '';

  installPhase = ''
    mkdir -p "$out/bin" "$out/gems"

    gem install \
      --install-dir "$out/gems" \
      ${finalAttrs.pname}-${finalAttrs.version}.gem

    makeWrapper \
      "$out/gems/gems/${finalAttrs.pname}-${finalAttrs.version}/bin/pdffdf" \
      "$out/bin/pdffdf" \
      --set GEM_PATH "$out/gems"
  '';
})
