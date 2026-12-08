
#!/usr/bin/env ruby

require 'digest'

if ARGV.length != 2
  puts "Usage: 10-password_cracked.rb HASHED_PASSWORD DICTIONARY_FILE"
  exit 1
end

hashed_password = ARGV[0]
dictionary_file = ARGV[1]

unless File.file?(dictionary_file)
  puts "Dictionary file not found."
  exit 1
end

found = false

File.foreach(dictionary_file) do |word|
  word = word.strip
  hash = Digest::SHA256.hexdigest(word)

  if hash == hashed_password
    puts "Password found: #{word}"
    found = true
    break
  end
end

unless found
  puts "Password not found in dictionary."
end

