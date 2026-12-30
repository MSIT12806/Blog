$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
if ((git branch --show-current) -ne 'main' -or (git status --porcelain)) { throw '請使用乾淨的 main' }
git fetch origin main
if ($LASTEXITCODE -or (git rev-parse HEAD) -ne (git rev-parse origin/main)) { throw '請先同步 origin/main' }
railway up -p e25cf7c5-d36e-4646-a740-ed9f075cba3a -e ecd2ab62-9c8f-49f7-82d3-7e8a5bfede9e -s f21eeabc-9236-4483-85fb-7136d4b6f60a --detach --message "personalweb-blog $(git rev-parse --short HEAD)"
if ($LASTEXITCODE) { throw 'Railway 未受理部署' }
Write-Host '已送出建置，仍須確認部署結果及公開路由。'
