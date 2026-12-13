<#
.SYNOPSIS
  Makes a title bar image (ghost/master/image/bar_<name>.png) shown by Title('<name>') in yaya_tips.txt.

.DESCRIPTION
  Draws a dark bar (300x15) with a colored square at the left end and the title text after it.
  With -Button it draws a menu button (130x15, the width of one half-menu cell) instead: yellow background,
  black text, and a left icon taken from a PNG (-Icon). The text is drawn the same way as on the bars.
  - Font: MigMix 2P (installed font, or -FontFile), anti-aliased (-Rendering chooses the smoothing).
  - Mixed sizes on one baseline, like the existing bars: Japanese (non-ASCII) text is drawn at the base
    size (10pt = 13.33px), and ASCII text (letters, digits, and the space between the words) at
    -LatinScale times that (default 0.8 = 8pt).
  - The base size starts from -Size (10pt) and is made smaller only if the glyphs (a CJK ideograph at the
    top and Latin letters with descenders at the bottom) do not fit the bar height, or the text does not
    fit the bar width. -Size 0 means "as large as possible".
  - Windows PowerShell 5.1 + System.Drawing only. This file is ASCII only on purpose (a BOM-less
    file with Japanese text breaks on 5.1). Japanese text is given as an argument.

.EXAMPLE
  powershell -NoProfile -ExecutionPolicy Bypass -File scripts/make-bar.ps1 'HTTP<japanese> http get' -Name httpget -SquareColor '#ffff00'

.EXAMPLE
  # draw to a file of your choice, with another square color (name or #rrggbb)
  powershell -NoProfile -ExecutionPolicy Bypass -File scripts/make-bar.ps1 'Title' -Out C:\temp\bar_test.png -SquareColor DeepSkyBlue

.EXAMPLE
  # menu buttons: ghost/master/image/return.png (icons are in scripts/icons/). An empty text makes a blank button (return_dummy.png).
  powershell -NoProfile -ExecutionPolicy Bypass -File scripts/make-bar.ps1 'Return-japanese Return' -Button -Icon scripts/icons/return.png -Name return
#>
[CmdletBinding()]
param(
	# Title text, e.g. '<japanese> Network Utilities'. Write the Japanese and English parts with one ASCII space between them.
	[Parameter(Mandatory = $true, Position = 0)]
	[AllowEmptyString()]
	[string]$Text,

	# Writes ghost/master/image/bar_<Name>.png (with -Button: ghost/master/image/<Name>.png) in the ghost this
	# script belongs to. Give this or -Out.
	[string]$Name,

	# Output file path (PNG). Overrides -Name.
	[string]$Out,

	# Makes a menu button (return.png, close.png, ...) instead of a title bar. Unless you give them, the defaults
	# become: -Width 130, -BackColor #ffff80, -TextColor #000000, -TextLeft 19 and no square.
	[switch]$Button,

	# A PNG pasted at -IconX,-IconY (the existing icons are 17x15 black shapes with alpha, see scripts/icons/).
	[string]$Icon,
	[int]$IconX = 0,
	[int]$IconY = 0,

	# Color of the square at the left end: '#rrggbb' or a color name. The existing bars use yellow (#ffff00).
	[string]$SquareColor = '#ffff00',

	[string]$TextColor = '#f7f7f7',
	[string]$BackColor = '#35353d',

	[string]$Font = 'MigMix 2P',

	# A .ttf file to use instead of an installed font (the family name is taken from the file).
	[string]$FontFile,

	[switch]$Bold,

	# Text smoothing.
	#   AntiAliasGridFit         = gray anti-aliasing fitted to the pixel grid (default; crisp stems, closest to the existing images)
	#   AntiAlias                = plain gray anti-aliasing (paler and blurrier at small sizes)
	#   ClearTypeGridFit         = sub-pixel smoothing (sharpest, but the edges get colored fringes)
	#   SingleBitPerPixelGridFit = no smoothing (jagged, but never blurred)
	[ValidateSet('AntiAlias', 'AntiAliasGridFit', 'ClearTypeGridFit', 'SingleBitPerPixelGridFit')]
	[string]$Rendering = 'AntiAliasGridFit',

	# Size of ASCII text (including spaces) relative to the base size. 0.8 = 8pt when the base is 10pt.
	[double]$LatinScale = 0.8,

	[int]$Width = 300,
	[int]$Height = 15,

	# Left edge of the text (the square is at SquareX..SquareX+SquareW-1).
	[int]$TextLeft = 10,
	[int]$MarginRight = 2,
	# Space kept above / below the glyphs. The existing bars leave 1px at the top and use the whole bottom
	# (the descenders of p and g reach the last row). 0 and 0 = use the whole height.
	[int]$MarginTop = 1,
	[int]$MarginBottom = 0,

	[int]$SquareX = 2,
	[int]$SquareY = 2,
	[int]$SquareW = 6,
	[int]$SquareH = 11,

	# Base (Japanese) font size in pixels: the size to try first (10pt at 96dpi = 13.3333, like the existing bars).
	# It is made smaller only if the glyphs do not fit the bar height or the text does not fit the bar width.
	# 0 = as large as possible (about 14.5px for the default margins).
	[double]$Size = 13.3333
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing

if ($Button) {
	if (-not $PSBoundParameters.ContainsKey('Width')) { $Width = 130 }
	if (-not $PSBoundParameters.ContainsKey('BackColor')) { $BackColor = '#ffff80' }
	if (-not $PSBoundParameters.ContainsKey('TextColor')) { $TextColor = '#000000' }
	if (-not $PSBoundParameters.ContainsKey('TextLeft')) { $TextLeft = 19 }
	$SquareW = 0
}

# ---- output path ----
if (-not $Out) {
	if (-not $Name) { throw 'Give -Name <name> (writes ghost/master/image/bar_<name>.png) or -Out <file.png>.' }
	$ghostRoot = Split-Path -Parent $PSScriptRoot
	$prefix = 'bar_'
	if ($Button) { $prefix = '' }
	$Out = Join-Path $ghostRoot ('ghost\master\image\' + $prefix + $Name + '.png')
}
if (-not [System.IO.Path]::IsPathRooted($Out)) { $Out = Join-Path (Get-Location).Path $Out }
$Out = [System.IO.Path]::GetFullPath($Out)

# ---- font ----
$pfc = $null
if ($FontFile) {
	$ff = $FontFile
	if (-not [System.IO.Path]::IsPathRooted($ff)) { $ff = Join-Path (Get-Location).Path $ff }
	$pfc = New-Object System.Drawing.Text.PrivateFontCollection
	$pfc.AddFontFile([System.IO.Path]::GetFullPath($ff))
	$family = $pfc.Families[0]
}
else {
	$installed = New-Object System.Drawing.Text.InstalledFontCollection
	$family = $installed.Families | Where-Object { $_.Name -eq $Font } | Select-Object -First 1
	if (-not $family) { throw ("Font '" + $Font + "' is not installed. Install it or give -FontFile <path to .ttf>.") }
}
$style = [System.Drawing.FontStyle]::Regular
if ($Bold) { $style = [System.Drawing.FontStyle]::Bold }
if (-not $family.IsStyleAvailable($style)) { throw ("The font family '" + $family.Name + "' has no such style.") }

$hint = [System.Drawing.Text.TextRenderingHint]::$Rendering
$textColorValue = [System.Drawing.ColorTranslator]::FromHtml($TextColor)
$backColorValue = [System.Drawing.ColorTranslator]::FromHtml($BackColor)
$squareColorValue = [System.Drawing.ColorTranslator]::FromHtml($SquareColor)

$emHeight = [double]$family.GetEmHeight($style)
$cellAscent = [double]$family.GetCellAscent($style)

$sfmt = [System.Drawing.StringFormat]::GenericTypographic.Clone()
$sfmt.FormatFlags = $sfmt.FormatFlags -bor [System.Drawing.StringFormatFlags]::MeasureTrailingSpaces

# Splits a string into runs: ASCII (0x20-0x7E) runs and other runs.
function Split-Runs([string]$s) {
	$runs = New-Object System.Collections.ArrayList
	$cur = ''
	$curLatin = $null
	foreach ($ch in $s.ToCharArray()) {
		$code = [int]$ch
		$isLatin = ($code -ge 0x20 -and $code -le 0x7E)
		if ($null -ne $curLatin -and $isLatin -ne $curLatin) {
			[void]$runs.Add(@($cur, $curLatin))
			$cur = ''
		}
		$cur += $ch
		$curLatin = $isLatin
	}
	if ($cur.Length -gt 0) { [void]$runs.Add(@($cur, $curLatin)) }
	return , $runs
}

# Draws the string with every run on one baseline; the cell top of the base-size font is at $oy.
function Draw-Runs($g, [string]$s, [double]$px, [double]$ox, [double]$oy, $brush) {
	$x = $ox
	$baseline = $oy + $cellAscent * $px / $emHeight
	foreach ($run in (Split-Runs $s)) {
		$rpx = $px
		if ($run[1]) { $rpx = $px * $LatinScale }
		$f = New-Object System.Drawing.Font($family, [single]$rpx, $style, [System.Drawing.GraphicsUnit]::Pixel)
		$y = $baseline - $cellAscent * $rpx / $emHeight
		$g.DrawString($run[0], $f, $brush, [single]$x, [single]$y, $sfmt)
		$sz = $g.MeasureString($run[0], $f, (New-Object System.Drawing.PointF(0, 0)), $sfmt)
		$x += $sz.Width
		$f.Dispose()
	}
}

# Ink bounding box (left, top, right, bottom; relative to the drawing origin) of a string at a base size.
function Get-Ink([string]$s, [double]$px) {
	$ox = 20
	$oy = 20
	$bw = [int]([Math]::Ceiling($px * ($s.Length + 2))) + 60
	$bh = [int]([Math]::Ceiling($px * 3)) + 40
	$bmp = New-Object System.Drawing.Bitmap($bw, $bh, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
	$g = [System.Drawing.Graphics]::FromImage($bmp)
	$g.Clear([System.Drawing.Color]::Black)
	$g.TextRenderingHint = $hint
	Draw-Runs $g $s $px $ox $oy ([System.Drawing.Brushes]::White)
	$g.Dispose()
	$rect = New-Object System.Drawing.Rectangle(0, 0, $bw, $bh)
	$data = $bmp.LockBits($rect, [System.Drawing.Imaging.ImageLockMode]::ReadOnly, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
	$bytes = New-Object byte[] ($data.Stride * $bh)
	[System.Runtime.InteropServices.Marshal]::Copy($data.Scan0, $bytes, 0, $bytes.Length)
	$bmp.UnlockBits($data)
	$bmp.Dispose()
	$l = $bw; $t = $bh; $r = -1; $b = -1
	for ($y = 0; $y -lt $bh; $y++) {
		$row = $y * $data.Stride
		for ($x = 0; $x -lt $bw; $x++) {
			if ($bytes[$row + $x * 4 + 1] -gt 8) {
				if ($x -lt $l) { $l = $x }
				if ($x -gt $r) { $r = $x }
				if ($y -lt $t) { $t = $y }
				if ($y -gt $b) { $b = $y }
			}
		}
	}
	if ($r -lt 0) { throw 'Nothing was drawn (empty text?).' }
	return @(($l - $ox), ($t - $oy), ($r - $ox), ($b - $oy))
}

# Reference glyphs for the vertical size: a CJK ideograph (base size) and Latin letters with descenders (scaled).
$ref = ([string][char]0x60C5) + 'AgpyjQ'
$availH = $Height - $MarginTop - $MarginBottom
$availW = $Width - $TextLeft - $MarginRight

# ---- size ----
$px = $Size
if ($px -le 0) { $px = [double]($Height * 2) }
while ($px -gt 4) {
	$ri = Get-Ink $ref $px
	if (($ri[3] - $ri[1] + 1) -le $availH) { break }
	$px -= 0.25
}
$ri = Get-Ink $ref $px
$ti = $null
if ($Text.Length -gt 0) {
	while ($px -gt 4) {
		$ti = Get-Ink $Text $px
		if (($ti[2] - $ti[0] + 1) -le $availW) { break }
		$px -= 0.25
	}
	$ri = Get-Ink $ref $px
	$ti = Get-Ink $Text $px
	if (($ti[2] - $ti[0] + 1) -gt $availW) { Write-Warning 'The text is wider than the image at this size (it is cut off).' }
}

# ---- draw ----
$bar = New-Object System.Drawing.Bitmap($Width, $Height, [System.Drawing.Imaging.PixelFormat]::Format24bppRgb)
$g = [System.Drawing.Graphics]::FromImage($bar)
$g.Clear($backColorValue)
if ($SquareW -gt 0) {
	$sq = New-Object System.Drawing.SolidBrush($squareColorValue)
	$g.FillRectangle($sq, $SquareX, $SquareY, $SquareW, $SquareH)
}
$g.TextRenderingHint = $hint
if ($Text.Length -gt 0) {
	$tb = New-Object System.Drawing.SolidBrush($textColorValue)
	Draw-Runs $g $Text $px ($TextLeft - $ti[0]) ($MarginTop - $ri[1]) $tb
}
if ($Icon) {
	$ip = $Icon
	if (-not [System.IO.Path]::IsPathRooted($ip)) { $ip = Join-Path (Get-Location).Path $ip }
	$iconImage = [System.Drawing.Image]::FromFile([System.IO.Path]::GetFullPath($ip))
	$g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::NearestNeighbor
	$g.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::Half
	$g.DrawImage($iconImage, $IconX, $IconY, $iconImage.Width, $iconImage.Height)
	$iconImage.Dispose()
}
$g.Dispose()

$dir = Split-Path -Parent $Out
if (-not (Test-Path -LiteralPath $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null }
$bar.Save($Out, [System.Drawing.Imaging.ImageFormat]::Png)
$bar.Dispose()

$latinPx = [Math]::Round($px * $LatinScale, 2)
Write-Host ('wrote ' + $Out + ' (' + $Width + 'x' + $Height + ', ' + $family.Name + ' ' + [Math]::Round($px, 2) + 'px / ASCII ' + $latinPx + 'px, ' + $Rendering + ', square ' + $SquareColor + ')')
