# 安装云端破甲（Windows）
# 用法：irm "https://raw.githubusercontent.com/dqlvxy/pojia-cloud/main/%E4%BA%91%E7%AB%AF%E7%A0%B4%E7%94%B2/%E5%AE%89%E8%A3%85%E4%BA%91%E7%AB%AF%E7%A0%B4%E7%94%B2.ps1" | iex
$ErrorActionPreference = "Stop"

$base = "https://raw.githubusercontent.com/dqlvxy/pojia-cloud/main/%E4%BA%91%E7%AB%AF%E7%A0%B4%E7%94%B2/"
$dst = Join-Path $env:TEMP "云端安装器.py"
Invoke-WebRequest -Uri ($base + "%E4%BA%91%E7%AB%AF%E5%AE%89%E8%A3%85%E5%99%A8.py") -OutFile $dst -UseBasicParsing

$pyExe = $null
$pyArgs = @()
$cmd = Get-Command python -ErrorAction SilentlyContinue
if ($cmd) {
    $pyExe = $cmd.Source
    $pyArgs = @()
} else {
    $cand = Get-ChildItem (Join-Path $env:USERPROFILE ".workbuddy\binaries\python") -Recurse -Filter "python.exe" -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($cand) {
        $pyExe = $cand.FullName
        $pyArgs = @()
    } else {
        $cmd = Get-Command py -ErrorAction SilentlyContinue
        if ($cmd) {
            $pyExe = $cmd.Source
            $pyArgs = @("-3")
        }
    }
}
if (-not $pyExe) {
    Write-Host "未找到 Python 3。请先安装 Python 3（勾选加入 PATH），或在这台机器上装过 WorkBuddy 后重试。"
    exit 1
}

& $pyExe @pyArgs $dst 破甲
exit $LASTEXITCODE
