class Hrust < Formula
  desc "Run Rust scripts in milliseconds, with permissions you set"
  homepage "https://github.com/deknowny/hrust"
  version "1.0.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/deknowny/hrust/releases/download/v1.0.0/hrust-v1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "4b66dd3137677f647f8154b107dc26f1aaa970a9d2ebf715ad70dbdfe7e089fe"
    end
    on_intel do
      url "https://github.com/deknowny/hrust/releases/download/v1.0.0/hrust-v1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "1a278aa33363bfd548ba03d37a6b90ea558e3e5a65661b6eb004069f2370654b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/deknowny/hrust/releases/download/v1.0.0/hrust-v1.0.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dc74a8d7a6a34fbf9c64d48dba5e284ffe298c90cec307fc88b93175a30f7456"
    end
    on_intel do
      url "https://github.com/deknowny/hrust/releases/download/v1.0.0/hrust-v1.0.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8d2050129ca066c36df5a957d0f362833298019357ec67b2b0ff5204e530dc44"
    end
  end

  def install
    bin.install "hrust"
  end

  test do
    (testpath/"hello.hrs").write <<~EOS
      fn main() {
          println!("hello");
      }
    EOS
    assert_equal "hello\n", shell_output("#{bin}/hrust run hello.hrs")
    assert_match version.to_s, shell_output("#{bin}/hrust --version")
  end
end
