# List the Newest Reports of a Sector – Ruby example (stdlib only)
# Usage: ruby sector_reports.rb
require "json"
require "net/http"
require "uri"

def call(method, url, body = nil)
  uri = URI(url)
  klass = { "GET" => Net::HTTP::Get, "POST" => Net::HTTP::Post, "PUT" => Net::HTTP::Put, "PATCH" => Net::HTTP::Patch, "DELETE" => Net::HTTP::Delete }[method]
  req = klass.new(uri)
  if body
    req["Content-Type"] = "application/json"
    req.body = body
  end
  res = Net::HTTP.start(uri.host, uri.port, use_ssl: true, read_timeout: 120) { |http| http.request(req) }
  abort "HTTP #{res.code}: #{res.body}" unless res.is_a?(Net::HTTPSuccess)
  res.body
end

uri = URI("https://api.makerhook.com/v1/reports")
uri.query = URI.encode_www_form('sector' => 'numerique-telecoms', 'sort' => 'newest', 'per_page' => '10')
response = call("GET", uri.to_s)

puts JSON.pretty_generate(JSON.parse(response))
