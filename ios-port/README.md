# PortedApp — Android APK → iOS 포팅 키트

Built by Olivia — SAKURA

## 사용 순서 (macOS)

1. `brew install xcodegen` (한 번만)
2. `chmod +x Scripts/*.sh`
3. `Scripts/convert.sh /path/to/디컴파일된_apk_루트`
   - jadx 출력 폴더나 apktool 출력 폴더 경로
   - AndroidManifest.xml / res/values/strings.xml / lib 가 있는 그 루트
4. `project.yml` 안 `DEVELOPMENT_TEAM` 에 애플 팀 ID 박기 (시뮬레이터면 생략 가능)
5. `Scripts/build.sh`

## 구조

- `Sources/App/` — 앱 진입, 포팅된 Activity 들어가는 곳
- `Sources/App/Generated/` — convert.sh 가 생성하는 Activity 스텁
- `Sources/AndroidShim/` — Android API → iOS 매핑 레이어
  - `Activity` → `UIViewController` (onCreate/onStart/onResume/...)
  - `Intent` → 네비게이션 + extras
  - `SharedPrefs` → `UserDefaults`
  - `Http` → `URLSession` (OkHttp/HttpURLConnection 대체)
  - `AndroidResources` → strings.xml 포팅본
  - `Toast` → UIAlertController 기반
- `Resources/android_strings.plist` — strings.xml 변환본

## 수동 포팅이 필요한 부분

- 각 `Generated/*.swift` 의 onCreate 바디 — 디컴파일된 Java/Smali 로직 그대로 옮기기
- 네이티브 `.so` 라이브러리 — Swift 로 재작성하거나 iOS 프레임워크로 교체
- Google Play Services → Apple 대체 (FCM → APNs, Maps → MapKit, etc.)
- Room/SQLite → Core Data 또는 GRDB
- WorkManager → BGTaskScheduler
- 권한 — `Generated/permissions.txt` 보고 `Info.plist` 에 `NS*UsageDescription` 수동 추가
