class Punchtape < Formula
  desc "External arbiter for AI coding agents: work runs start to finish, with every claim proven"
  homepage "https://punchtape.dev"
  version "0.6.1"
  license "MIT"
  head "https://github.com/neurophant/punchtape.git", branch: "main"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/neurophant/punchtape/releases/download/v0.6.1/punchtape-darwin-amd64"
      sha256 "bb8157a23487d296e4e546541839f0d2d8474d2da440f17fcfecefa2464ee2ed"
    else
      url "https://github.com/neurophant/punchtape/releases/download/v0.6.1/punchtape-darwin-arm64"
      sha256 "b52eeea68f8843a4b16f291918de8e92abca1c2a4599888757c8bf69b64017b6"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/neurophant/punchtape/releases/download/v0.6.1/punchtape-linux-amd64"
      sha256 "ff73d48d68d6dbb30df239adcebe537cf5c3c52444262a7cf34353acdd1322af"
    else
      url "https://github.com/neurophant/punchtape/releases/download/v0.6.1/punchtape-linux-arm64"
      sha256 "69ccf8d20e2bcddce16cf86a690083d82ab4d6f4725bb0800c1677594e0e43bd"
    end
  end

  def install
    binary = Dir["punchtape-*"].reject { |f| f.end_with?(".sha256") }.first
    bin.install binary => "punchtape"
  end

  test do
    # без аргументов машина печатает свой контракт и ничего не создаёт
    assert_match "the contract", shell_output("#{bin}/punchtape 2>&1 || true")
  end
end
