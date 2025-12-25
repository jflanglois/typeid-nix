{ buildGoModule, fetchFromGitHub, lib }: buildGoModule (final: {
  pname = "typeid";
  version = "0.1.1";

  src = fetchFromGitHub {
    owner = "jetify-com";
    repo = "typeid";
    rev = "v${final.version}";
    hash = "sha256-HI7oq2uhIH52urX6mz8loZ5WVGmCIHHb1RkZ+Ymwq14=";
  };

  vendorHash = "sha256-x+qPOwP8Vqwmnk0hQs9+T5HfpU1dFzFDBJ7A3WdWwjs=";

  meta = {
    description = "A golang implementation of TypeIDs";
    homepage = "https://github.com/jetify-com/typeid-go";
    license = lib.licenses.asl20;
    mainProgram = "typeid-cli";
    maintainers = with lib.maintainers; [ jflanglois ];
  };
})
