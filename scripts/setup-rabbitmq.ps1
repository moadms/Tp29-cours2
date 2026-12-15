# Script PowerShell pour automatiser les étapes 7 à 13 via l'API Management RabbitMQ (http://localhost:15672)
$baseUrl = "http://localhost:15672/api"
$pair = "guest:guest"
$bytes = [System.Text.Encoding]::ASCII.GetBytes($pair)
$base64 = [System.Convert]::ToBase64String($bytes)
$headers = @{ Authorization = "Basic $base64"; "Content-Type" = "application/json" }

Write-Host "1. Création de l'Exchange '2iteExchange' (direct, durable)..."
Invoke-RestMethod -Uri "$baseUrl/exchanges/%2F/2iteExchange" -Method Put -Headers $headers -Body '{"type":"direct","durable":true}'

Write-Host "2. Création de la Queue '2iteQueue' (classic, durable)..."
Invoke-RestMethod -Uri "$baseUrl/queues/%2F/2iteQueue" -Method Put -Headers $headers -Body '{"durable":true}'

Write-Host "3. Binding '2iteExchange' -> '2iteQueue' (routing key vide)..."
Invoke-RestMethod -Uri "$baseUrl/bindings/%2F/e/2iteExchange/q/2iteQueue" -Method Post -Headers $headers -Body '{"routing_key":""}'

Write-Host "4. Publication d'un message de test..."
$pubBody = '{"properties":{},"routing_key":"","payload":"Hi from RabbitMQ Management API (TP 29)","payload_encoding":"string"}'
Invoke-RestMethod -Uri "$baseUrl/exchanges/%2F/2iteExchange/publish" -Method Post -Headers $headers -Body $pubBody

Write-Host "5. Lecture du message depuis '2iteQueue' (Nack + requeue=true)..."
$getBody = '{"count":1,"ackmode":"ack_requeue_true","encoding":"auto"}'
$res = Invoke-RestMethod -Uri "$baseUrl/queues/%2F/2iteQueue/get" -Method Post -Headers $headers -Body $getBody
$res | Format-List payload, exchange, routing_key, message_count
