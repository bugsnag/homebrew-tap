class BugsnagCli < Formula
  desc "CLI for uploading symbol files and creating releases on your BugSnag dashboard"
  homepage "https://docs.bugsnag.com/build-integrations/bugsnag-cli/"
  license "MIT"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/bugsnag/bugsnag-cli/releases/download/v3.10.9/x86_64-macos-bugsnag-cli"
      sha256 "fbb17caf115d7eaa009d821968363a20da40a7734a9f5d559fb9fbc12603d0b3"
    elsif Hardware::CPU.arm?
      url "https://github.com/bugsnag/bugsnag-cli/releases/download/v3.10.9/arm64-macos-bugsnag-cli"
      sha256 "649cc787292ceee938501dfc0a978feabae401af3cfd60b2261aea1a73c021b4"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/bugsnag/bugsnag-cli/releases/download/v3.10.9/x86_64-linux-bugsnag-cli"
      sha256 "925633056670e1d4835fb2b50d75181ac32a5abd0c24b5c6981ef828b0667140"
    elsif Hardware::CPU.arm?
      url "https://github.com/bugsnag/bugsnag-cli/releases/download/v3.10.9/arm64-linux-bugsnag-cli"
      sha256 "68b61dc1f149b83908a0fe7f8042bdcf926b50d0c32d11450be5b560fd795330"
    elsif Hardware::CPU.is_32_bit?
      url "https://github.com/bugsnag/bugsnag-cli/releases/download/v3.10.9/i386-linux-bugsnag-cli"
      sha256 "3a3ce20e4f41dd68d80151294b4855513e39495e53790c9e38285d496e760365"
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
