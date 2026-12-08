
#!/usr/bin/env ruby

require 'net/http'
require 'uri'
require 'json'

def get_request(url)
  uri = URI(url)
  response = Net::HTTP.get_response(uri)

  puts "Response status: #{response.code} #{response.message}"

  body = JSON.parse(response.body)
  puts "Response body: #{JSON.pretty_generate(body)}"
end

