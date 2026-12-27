class Bloodmem < Formula
  desc "Permanent, append-only memory CLI for AI agents"
  homepage "https://github.com/VanTanev/bloodmem"
  version "0.5.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    depends_on arch: :arm64

    url "https://github.com/VanTanev/bloodmem/releases/download/v#{version}/bloodmem-macos-arm64.tar.gz"
    sha256 "0e955c47b71073ad4be3dcebac30486352295cf18136b66917c645cc033f669d"
  end

  on_linux do
    on_intel do
      url "https://github.com/VanTanev/bloodmem/releases/download/v#{version}/bloodmem-linux-x86_64.tar.gz"
      sha256 "fc643aaac15a3a58856607fe2e4c97e12812a1a9dc3a747407910da105b6fca9"
    end

    on_arm do
      url "https://github.com/VanTanev/bloodmem/releases/download/v#{version}/bloodmem-linux-arm64.tar.gz"
      sha256 "0f953606e79f58785507bd2b21ab95cda42dd642a592d94f26ed844dd7e355af"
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
