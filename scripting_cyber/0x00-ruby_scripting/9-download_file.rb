
#!/usr/bin/env ruby

require 'open-uri'
require 'uri'
require 'fileutils'

if ARGV.length != 2
  puts "Usage: 9-download_file.rb URL LOCAL_FILE_PATH"
  exit 1
end

url = ARGV[0]
local_file_path = ARGV[1]

puts "Downloading file from #{url}..."

URI.open(url) do |file|
  FileUtils.mkdir_p(File.dirname(local_file_path))
  File.open(local_file_path, 'wb') do |output|
    output.write(file.read)
  end
end

puts "File downloaded and saved to #{local_file_path}."

