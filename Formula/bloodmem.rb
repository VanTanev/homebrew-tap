# Homebrew Formula template for VanTanev/homebrew-tap (Formula/bloodmem.rb).
# The release workflow populates 0.1.0 and __SHA256_*__ placeholders from
# SHA256SUMS.txt and attaches the ready-to-publish bloodmem.rb to each release.
# A Formula (rather than a Cask) avoids macOS download quarantine on CLI binaries.
# Install once published:
#   brew install VanTanev/tap/bloodmem
#   bmem init

class Bloodmem < Formula
  desc "Permanent, append-only memory CLI for AI agents"
  homepage "https://github.com/VanTanev/bloodmem"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    depends_on arch: :arm64

    url "https://github.com/VanTanev/bloodmem/releases/download/v#{version}/bloodmem-macos-arm64.tar.gz"
    sha256 "80ec00731766a7cb83601481fe9b60c952aee28c785272f67b8a1d66a5b4b10a"
  end

  on_linux do
    on_intel do
      url "https://github.com/VanTanev/bloodmem/releases/download/v#{version}/bloodmem-linux-x86_64.tar.gz"
      sha256 "245fc50ac70686c8fa13e371c268f511c8089fff6180c604de61cb7cbd1c7210"
    end

    on_arm do
      url "https://github.com/VanTanev/bloodmem/releases/download/v#{version}/bloodmem-linux-arm64.tar.gz"
      sha256 "a9e3dd6e50f26254b7c48519a31baa15c8d48a9cec8a982eb2572101f00466e9"
    end
  end

  def install
    bin.install "bmem"
    doc.install "third-party"
  end

  def caveats
    <<~EOS
      Run `bmem init` once to create ~/.bloodmem/memory (or reuse ~/.optmem/memory if present) and print the setup block for AGENTS.md.
      Optional hybrid search models live in ~/.bloodmem/models, ~/.optmem/models, or $BLOODMEM_MODELS.
    EOS
  end

  test do
    %w[LICENSE THIRD-PARTY-NOTICES.md UNICODE-LICENSE.txt NOTICES.txt].each do |notice|
      assert_predicate doc/"third-party"/notice, :size?
    end
    ENV["MEMORY_DIR"] = (testpath/"memory").to_s
    assert_match "Created", shell_output("#{bin}/bmem init")
    assert_match "You are awake.", shell_output("#{bin}/bmem wake")
  end
end
