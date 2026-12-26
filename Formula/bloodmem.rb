class Bloodmem < Formula
  desc "Permanent, append-only memory CLI for AI agents"
  homepage "https://github.com/VanTanev/bloodmem"
  version "0.3.1"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    depends_on arch: :arm64

    url "https://github.com/VanTanev/bloodmem/releases/download/v#{version}/bloodmem-macos-arm64.tar.gz"
    sha256 "2cc73059953a010808f8296cc4c30525e5fd5177839b3d41311ba03c77cef1bf"
  end

  on_linux do
    on_intel do
      url "https://github.com/VanTanev/bloodmem/releases/download/v#{version}/bloodmem-linux-x86_64.tar.gz"
      sha256 "192cca7f9fce3e93649214a4bab82493b06bcadb999ffcebd063a9ccf1c494d9"
    end

    on_arm do
      url "https://github.com/VanTanev/bloodmem/releases/download/v#{version}/bloodmem-linux-arm64.tar.gz"
      sha256 "1061176a8c84f34b1890428f1031d2fc50da68afaf6ce6d5b48249d83733a91e"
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
