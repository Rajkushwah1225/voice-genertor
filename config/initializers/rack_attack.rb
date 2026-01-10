Rack::Attack.throttle("voice_requests/ip", limit: 5, period: 1.minute) do |req|
  req.ip if req.path == '/generate_voice' && req.post?
end
