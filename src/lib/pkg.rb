require "net/http"
require "uri"
require "fileutils"

LIB_DIR = File.expand_path("~/.local/share/fnbash/libs")

def download(url, redirects = 5)
  raise "Too many redirects" if redirects < 0

  uri = URI.parse(url)

  unless uri.is_a?(URI::HTTPS)
    raise "Only HTTPS URLs are supported"
  end

  response = Net::HTTP.start(
    uri.host,
    uri.port,
    use_ssl: true,
    open_timeout: 10,
    read_timeout: 30
  ) do |http|
    http.get(uri.request_uri)
  end

  case response
  when Net::HTTPSuccess
    response.body
  when Net::HTTPRedirection
    download(
      URI.join(url, response["location"]).to_s,
      redirects - 1
    )
  else
    raise "Download failed: #{response.code}"
  end
end

def install(manifest, base = nil)
  FileUtils.mkdir_p(LIB_DIR)

  manifest.each_line do |line|
    line = line.strip

    next if line.empty? || line.start_with?("#", "--")

    if base
      url = URI.join(base, line).to_s
    else
      url = line
    end

    uri = URI.parse(url)
    name = File.basename(uri.path)

    unless name.match?(/\A[a-zA-Z0-9_-]+\.fnb\z/)
      raise "Invalid library name: #{name}"
    end

    path = File.join(LIB_DIR, name)

    puts "Installing #{name}..."

    content = download(url)
    File.write(path, content)

    puts "Installed #{name}"
  end
end

def list
  FileUtils.mkdir_p(LIB_DIR)

  Dir.children(LIB_DIR).sort.each do |name|
    puts name
  end
end

def remove(name)
  unless name && name.match?(/\A[a-zA-Z0-9_-]+(?:\.fnb)?\z/)
    raise "Invalid library name"
  end

  name += ".fnb" unless name.end_with?(".fnb")

  path = File.join(LIB_DIR, name)

  if File.file?(path)
    File.delete(path)
    puts "Removed #{name}"
  else
    puts "Library not found"
  end
end

begin
  case ARGV[0]
  when "--install"
    source = ARGV[1]

    if source == "."
      install(File.read("FnBashF.txt"))

    elsif source && source.start_with?("https://")
      url = source

      unless url.end_with?("/FnBashCmd.txt")
        url = url.sub(/\/+$/, "") + "/FnBashCmd.txt"
      end

      install(download(url), url)

    else
      raise "Usage: pkg.rb --install . or URL"
    end

  when "--list"
    list

  when "--remove"
    remove(ARGV[1])

  else
    puts "FnBash Package Manager v0.1"
    puts "--install ."
    puts "--install URL"
    puts "--list"
    puts "--remove NAME"
  end

rescue StandardError => e
  warn "Error: #{e.message}"
  exit 1
end