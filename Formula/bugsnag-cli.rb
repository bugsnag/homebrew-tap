class BugsnagCli < Formula
  desc "CLI for uploading symbol files and creating releases on your BugSnag dashboard"
  homepage "https://docs.bugsnag.com/build-integrations/bugsnag-cli/"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/bugsnag/bugsnag-cli/releases/download/v3.10.8/x86_64-macos-bugsnag-cli"
      sha256 "71311015b9771cf727e0451799a882e586dc841ad3adf9a5309d606a9a33afa1"
    elsif Hardware::CPU.arm?
      url "https://github.com/bugsnag/bugsnag-cli/releases/download/v3.10.8/arm64-macos-bugsnag-cli"
      sha256 "c1426be932d5869cb5492dbee9afd4948e5095728b5a0195fe854b66a338ad72"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/bugsnag/bugsnag-cli/releases/download/v3.10.8/x86_64-linux-bugsnag-cli"
      sha256 "4eb44cb4a4add37ea3f29b886901b8a04aee142697dac3f51825556fe522cf0b"
    elsif Hardware::CPU.arm?
      url "https://github.com/bugsnag/bugsnag-cli/releases/download/v3.10.8/arm64-linux-bugsnag-cli"
      sha256 "6a7cbf79fe19995bb945a4096b0312a8a428b13c6f74e07e6610aca37b151672"
    elsif Hardware::CPU.is_32_bit?
      url "https://github.com/bugsnag/bugsnag-cli/releases/download/v3.10.8/i386-linux-bugsnag-cli"
      sha256 "e59f457da2bbba7fdfc9658267da0bf115e7e3561c35806aa965481f5e879181"
    end
  end

  def install
    cli_name =
      if OS.mac?
        if Hardware::CPU.intel?
          "x86_64-macos-bugsnag-cli"
        else
          "arm64-macos-bugsnag-cli"
        end
      elsif OS.linux?
        if Hardware::CPU.intel?
          "x86_64-linux-bugsnag-cli"
        elsif Hardware::CPU.arm?
          "arm64-linux-bugsnag-cli"
        elsif Hardware::CPU.is_32_bit?
          "i386-linux-bugsnag-cli"
        end
      end

    bin.install cli_name => "bugsnag-cli"
    chmod 0755, bin/"bugsnag-cli"
  end

  test do
    system "#{bin}/bugsnag-cli", "--version"
  end
end
