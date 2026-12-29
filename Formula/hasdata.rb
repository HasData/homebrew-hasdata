# typed: false
# frozen_string_literal: true

class Hasdata < Formula
  desc "Single-binary CLI for every HasData API — SERP, web scraping, Amazon, Zillow, and more"
  homepage "https://hasdata.com"
  version "0.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HasData/hasdata-cli/releases/download/v#{version}/hasdata_#{version}_Darwin_arm64.tar.gz"
      sha256 "9a5f6f6e73065295638992d9a39e1e40b1ee539595db17fc9b1dca7aa89c7885"
    else
      url "https://github.com/HasData/hasdata-cli/releases/download/v#{version}/hasdata_#{version}_Darwin_x86_64.tar.gz"
      sha256 "509c6786d84a3d456aa70a6625c6ea5daffaeef6977b0144451d42251e122589"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/HasData/hasdata-cli/releases/download/v#{version}/hasdata_#{version}_Linux_arm64.tar.gz"
      sha256 "0d1b2141d48dfa8ef0d627588a8036b8bc75e03435c36632e3a3d89b079213be"
    else
      url "https://github.com/HasData/hasdata-cli/releases/download/v#{version}/hasdata_#{version}_Linux_x86_64.tar.gz"
      sha256 "91f92277701e44af593835ffd9036a32d1a6e9a591b69f0df4df7392150eb935"
    end
  end

  def install
    bin.install "hasdata"
  end

  def post_install
    system "#{bin}/hasdata", "completion", "bash",
           "--output", "#{bash_completion}/hasdata" rescue nil
    system "#{bin}/hasdata", "completion", "zsh",
           "--output", "#{zsh_completion}/_hasdata" rescue nil
    system "#{bin}/hasdata", "completion", "fish",
           "--output", "#{fish_completion}/hasdata.fish" rescue nil
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hasdata --version")
    assert_match "HASDATA_API_KEY", shell_output("#{bin}/hasdata --help")
  end
end
