$env:PATH = "D:\flutter\bin;" + $env:PATH
flutter analyze
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
flutter test
exit $LASTEXITCODE
