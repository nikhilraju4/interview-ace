# PowerShell script to set up environment variables

Write-Host "==================================" -ForegroundColor Cyan
Write-Host "Interview Ace - Environment Setup" -ForegroundColor Cyan
Write-Host "==================================" -ForegroundColor Cyan
Write-Host ""

# Check if .env.local already exists
if (Test-Path ".env.local") {
    Write-Host "⚠️  .env.local file already exists!" -ForegroundColor Yellow
    $overwrite = Read-Host "Do you want to overwrite it? (y/n)"
    if ($overwrite -ne "y") {
        Write-Host "Setup cancelled. Existing file preserved." -ForegroundColor Yellow
        exit
    }
}

Write-Host "📝 Please enter your OpenRouter API key:" -ForegroundColor Green
Write-Host "   (Get it from https://openrouter.ai/)" -ForegroundColor Gray
Write-Host ""
$apiKey = Read-Host "API Key"

if ([string]::IsNullOrWhiteSpace($apiKey)) {
    Write-Host "❌ Error: API key cannot be empty!" -ForegroundColor Red
    exit 1
}

# Create .env.local file
$envContent = @"
OPENROUTER_API_KEY=$apiKey
NEXT_PUBLIC_APP_URL=http://localhost:3000
"@

$envContent | Out-File -FilePath ".env.local" -Encoding UTF8

Write-Host ""
Write-Host "✅ Environment file created successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "1. Install dependencies: npm install" -ForegroundColor White
Write-Host "2. Run development server: npm run dev" -ForegroundColor White
Write-Host "3. Open http://localhost:3000 in your browser" -ForegroundColor White
Write-Host ""
Write-Host "For deployment to Vercel, see DEPLOYMENT.md" -ForegroundColor Gray
