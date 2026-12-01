# Sends a mix of requests through the gateway so the logs have something to summarize.
# Run from the api-gateway-local folder.

$aaronKey = "REPLACE_WITH_YOUR_KEY"
$testKey  = "REPLACE_WITH_TEST_KEY"
$badKey   = "not-a-real-key"

# 8 requests with aaron's key (will hit the 5-per-minute limit, so expect some 429s)
for ($i = 1; $i -le 8; $i++) {
    curl.exe -s -o NUL -H "apikey: $aaronKey" http://localhost:8000/records
}

# 3 requests with the test-client key
for ($i = 1; $i -le 3; $i++) {
    curl.exe -s -o NUL -H "apikey: $testKey" http://localhost:8000/records
}

# 2 requests with no key (expect 401)
for ($i = 1; $i -le 2; $i++) {
    curl.exe -s -o NUL http://localhost:8000/records
}

# 1 request with a bad key (expect 401)
curl.exe -s -o NUL -H "apikey: $badKey" http://localhost:8000/records

Write-Host "Traffic sent. Run summarize-logs.ps1 next."
