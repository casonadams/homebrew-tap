require "digest"
require "json"
require "open-uri"
require "rubygems/version"

formula_path = "Formula/eave.rb"
formula = File.read(formula_path)
release = JSON.parse(URI.open("https://api.github.com/repos/casonadams/eave/releases/latest",
                              "User-Agent" => "homebrew-tap-eave-updater").read)
tag = release.fetch("tag_name")
version_pattern = /(?:0|[1-9]\d*)\.(?:0|[1-9]\d*)\.(?:0|[1-9]\d*)/
abort "Latest release is not a stable version" unless tag.match?(/\Av#{version_pattern}\z/) &&
                                                       release.fetch("draft") == false &&
                                                       release.fetch("prerelease") == false
url_pattern = %r{^  url "https://github\.com/casonadams/eave/archive/refs/tags/v(#{version_pattern})\.tar\.gz"$}
checksum_pattern = /^  sha256 "([0-9a-f]{64})"$/
current = formula.match(url_pattern) or abort "Cannot find the Eave source URL"
abort "Cannot find the Eave source checksum" unless formula.scan(checksum_pattern).length == 1
abort "Ambiguous Eave source URL" unless formula.scan(url_pattern).length == 1

if Gem::Version.new(tag.delete_prefix("v")) <= Gem::Version.new(current[1])
  puts "Formula is already at or newer than #{tag}"
  exit
end

archive_url = "https://codeload.github.com/casonadams/eave/tar.gz/refs/tags/#{tag}"
checksum = URI.open(archive_url, "User-Agent" => "homebrew-tap-eave-updater") do |archive|
  digest = Digest::SHA256.new
  digest.update(chunk) while (chunk = archive.read(64 * 1024))
  digest.hexdigest
end
abort "Invalid source checksum" unless checksum.match?(/\A[0-9a-f]{64}\z/)
formula.sub!(url_pattern, "  url \"https://github.com/casonadams/eave/archive/refs/tags/#{tag}.tar.gz\"")
formula.sub!(checksum_pattern, "  sha256 \"#{checksum}\"")
File.write(formula_path, formula)
puts "Updated Eave to #{tag}"
