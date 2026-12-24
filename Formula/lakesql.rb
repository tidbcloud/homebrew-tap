class Lakesql < Formula
  desc "TiDB Cloud Lake native command-line tool"
  homepage "https://github.com/tidbcloud/lakesql"
  version "0.35.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://lakesql-bin.tidbcloud.com/lakesql/v#{version}/lakesql-aarch64-apple-darwin.tar.gz"
      sha256 "044a3cb1fb227b4ef863a3c54a946e748cec0937cc4c3ed5e0d38339b36558a0"
    end

    on_intel do
      url "https://lakesql-bin.tidbcloud.com/lakesql/v#{version}/lakesql-x86_64-apple-darwin.tar.gz"
      sha256 "45b3c985a2ce47f81f8870ad87e14f8690b25b9c37ea8ed712dab1e3cbdec93e"
    end
  end

  def install
    bin.install "lakesql"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lakesql --version")
  end
end
