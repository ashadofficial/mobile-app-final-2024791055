$ErrorActionPreference = 'Stop'
$target = 'D:\Ashad Recipe Explorer'
if (!(Test-Path $target)) { New-Item -ItemType Directory -Path $target | Out-Null }
if (!(Test-Path "$target\android\app\src\main\AndroidManifest.xml")) {
    flutter create --project-name recipe_explorer --platforms=android "$target"
    if ($LASTEXITCODE -ne 0) { throw 'Flutter create failed' }
}
if ((Resolve-Path $PSScriptRoot).Path -ne (Resolve-Path $target).Path) {
    foreach ($item in @('lib','assets','test','pubspec.yaml','README.md')) {
        Copy-Item (Join-Path $PSScriptRoot $item) $target -Recurse -Force
    }
}
$manifest = "$target\android\app\src\main\AndroidManifest.xml"
$m = Get-Content $manifest -Raw
if ($m -notmatch 'android.permission.INTERNET') { $m = $m -replace '<application', '<uses-permission android:name="android.permission.INTERNET" /><application' }
$m = $m -replace 'android:label="[^"]*"', 'android:label="Ashad Recipe Explorer"'
Set-Content $manifest $m -Encoding UTF8
Set-Location $target
$gradle = Join-Path $target 'android/gradle.properties'
if (Test-Path $gradle) {
    $g = Get-Content $gradle -Raw
    $g = $g -replace '(?m)^kotlin\.incremental=.*\r?\n?', ''
    $g = $g -replace '(?m)^kotlin\.compiler\.execution\.strategy=.*\r?\n?', ''
    Set-Content $gradle ($g.TrimEnd() + "`r`nkotlin.incremental=false`r`nkotlin.compiler.execution.strategy=in-process") -Encoding ASCII
}
flutter pub get
if ($LASTEXITCODE -ne 0) { throw 'pub get failed' }
flutter run
