class Bloodmem < Formula
  desc "Permanent, append-only memory CLI for AI agents"
  homepage "https://github.com/VanTanev/bloodmem"
  version "0.6.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    depends_on arch: :arm64

    url "https://github.com/VanTanev/bloodmem/releases/download/v#{version}/bloodmem-macos-arm64.tar.gz"
    sha256 "98d1daa11806b42bb95578a5a85990cf68eeed80320a1ac92465f4b5262c68e3"
  end

  on_linux do
    on_intel do
      url "https://github.com/VanTanev/bloodmem/releases/download/v#{version}/bloodmem-linux-x86_64.tar.gz"
      sha256 "17a8c7bc5919092b656814cbcebdfe2cb179035c5bf2b70d1f7d43340cd041e2"
    end

    on_arm do
      url "https://github.com/VanTanev/bloodmem/releases/download/v#{version}/bloodmem-linux-arm64.tar.gz"
      sha256 "972b35157b1999e98c7b9bacf4f779a5f1b799d9504bc8cbf1b32202f3d5a6f7"
    end
  end

  def install
    bin.install "memo"
    doc.install "third-party"
  end

  def caveats
    <<~EOS
      Run `memo init` once to create ~/.bloodmem/memory (or reuse ~/.optmem/memory if present) and print the setup block for AGENTS.md.
      Optional hybrid search models live in ~/.bloodmem/models, ~/.optmem/models, or $BLOODMEM_MODELS.
    EOS
  end

  test do
    %w[LICENSE THIRD-PARTY-NOTICES.md UNICODE-LICENSE.txt NOTICES.txt].each do |notice|
      assert_predicate doc/"third-party"/notice, :size?
    end
    ENV["MEMORY_DIR"] = (testpath/"memory").to_s
    assert_match "Created", shell_output("#{bin}/memo init")
    assert_match "You are awake.", shell_output("#{bin}/memo wake")
  end
end
