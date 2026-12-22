param(
    [ValidateSet("debug", "release")]
    [string]$Mode = "debug"
)
$env:PATH = "D:\flutter\bin;" + $env:PATH
$env:JAVA_HOME = "D:\jdk-17\jdk-17.0.20.1+1"
$env:ANDROID_HOME = "C:\Users\ACER\AppData\Local\Android\Sdk"

if ($Mode -eq "release") {
    flutter build apk --release
} else {
    flutter build apk --debug
}
exit $LASTEXITCODE
