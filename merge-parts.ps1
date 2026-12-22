# 雪鲸冬装 6.5 分卷合并脚本（Windows PowerShell）
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location -LiteralPath $root

$bundles = @(
    @{ Out = '雪鲸-dsh-pet整套冬装.zip'; Base = 'snowfin-dsh-pet-winter.zip'; Parts = 5; Sha256 = '28C013F0EC00A4531656D5C994C3837F42D751E3DBC16ABE4195F4F4C441D2C3' },
    @{ Out = '雪鲸-Lysmor双素材包.zip'; Base = 'snowfin-lysmor-winter.zip'; Parts = 4; Sha256 = 'E229CCE853C551D9568E60C5724E060E66B861A5D9A49EB1AECF051DBD885F7C' }
)

$failed = $false
foreach ($b in $bundles) {
    $out = Join-Path $root $b.Out

    if (Test-Path -LiteralPath $out) {
        $existing = (Get-FileHash -LiteralPath $out -Algorithm SHA256).Hash
        if ($existing -eq $b.Sha256) {
            Write-Host "[已存在] $($b.Out) 校验通过"
            continue
        }
        Write-Host "[重新合并] $($b.Out) 已存在但 SHA-256 不匹配"
        Remove-Item -LiteralPath $out -Force
    }

    $missing = @()
    for ($i = 1; $i -le $b.Parts; $i++) {
        $p = Join-Path $root ('{0}.{1:000}' -f $b.Base, $i)
        if (-not (Test-Path -LiteralPath $p)) { $missing += ('{0}.{1:000}' -f $b.Base, $i) }
    }
    if ($missing.Count -gt 0) {
        Write-Host "[缺少分卷] $($missing -join ', ')"
        $failed = $true
        continue
    }

    $dst = [System.IO.File]::Create($out)
    try {
        for ($i = 1; $i -le $b.Parts; $i++) {
            $p = Join-Path $root ('{0}.{1:000}' -f $b.Base, $i)
            Write-Host "合并 $($b.Out) 第 $i/$($b.Parts) 卷 ..."
            $src = [System.IO.File]::OpenRead($p)
            try { $src.CopyTo($dst) } finally { $src.Dispose() }
        }
    } finally { $dst.Dispose() }

    $hash = (Get-FileHash -LiteralPath $out -Algorithm SHA256).Hash
    if ($hash -eq $b.Sha256) {
        Write-Host "[OK] $($b.Out) SHA-256 校验通过：$hash"
    } else {
        Write-Host "[校验失败] $($b.Out) 得到 $hash，应为 $($b.Sha256)"
        $failed = $true
    }
}

if ($failed) { exit 1 }
Write-Host '全部分卷已合并，校验通过。'
