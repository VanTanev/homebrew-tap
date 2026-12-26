class Bloodmem < Formula
  desc "Permanent, append-only memory CLI for AI agents"
  homepage "https://github.com/VanTanev/bloodmem"
  version "0.4.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    depends_on arch: :arm64

    url "https://github.com/VanTanev/bloodmem/releases/download/v#{version}/bloodmem-macos-arm64.tar.gz"
    sha256 "dd8bc23905d87522b78f0733a83983d026398d3337f831ef80da1de7463cc5c7"
  end

  on_linux do
    on_intel do
      url "https://github.com/VanTanev/bloodmem/releases/download/v#{version}/bloodmem-linux-x86_64.tar.gz"
      sha256 "51effe78aea461d9033dec2c134ac48a4c8b3a0e8c9e83e936562dd890d80669"
    end

    on_arm do
      url "https://github.com/VanTanev/bloodmem/releases/download/v#{version}/bloodmem-linux-arm64.tar.gz"
      sha256 "000c0867af4c683f94d0e946ed4acd451a0611eb265901618908b7ffcb76f464"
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
