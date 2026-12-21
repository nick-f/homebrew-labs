class NoCap < Formula
  desc "Rebind Caps Lock to be Escape"
  homepage "https://github.com/nick-f/no-cap"
  url "https://github.com/nick-f/no-cap/archive/refs/tags/v1.tar.gz"
  sha256 "34bf9e270c96cf60fa9dd55b8f2a44ae0925d0e66c88d1497d89808c28d7ad59"
  license "MIT"

  depends_on :macos

  def install
    bin.install "no-cap.sh" => "no-cap"
    (var/"log").mkpath
  end

  service do
    run [opt_bin/"no-cap"]
    run_type :immediate
    run_at_load true
    keep_alive false
    working_dir HOMEBREW_PREFIX
    environment_variables PATH: std_service_path_env
    log_path var/"log/no-cap.out.log"
    error_log_path var/"log/no-cap.err.log"
  end

  test do
    assert_predicate bin/"no-cap", :executable?
  end
end
