# 구글 플레이 출시 안내서

「모아의 케이크 만들기」를 구글 플레이에 올리는 순서예요. ✅는 이미 준비해 둔 것, 👤는 직접 하셔야 하는 것이에요.

## 준비물 (이 저장소)
| | 무엇 | 어디에 |
|---|---|---|
| ✅ | 앱 이름·짧은 설명·자세한 설명·설문 답변 | `store/listing.md` |
| ✅ | 앱 아이콘 512×512 | `icons/icon-512.png` |
| ✅ | 그래픽 이미지 1024×500 | `store/feature-graphic.png` |
| ✅ | 휴대폰 스크린샷 6장 (1080×1620) | `store/screenshot-1.png` ~ `-6.png` |
| ✅ | 개인정보처리방침 | https://haryuldev.github.io/moa-cake/privacy.html |
| ✅ | 앱 설치 정보 (manifest, 아이콘, 오프라인) | `manifest.webmanifest`, `sw.js` |
| ✅ | 앱 연결 파일 틀 | `store/assetlinks.json` |

스크린샷을 다시 찍으려면: 로컬 서버(`node .claude/serve.js`)를 켜고 `store/make-images.ps1`을 실행해요.

## 1단계 👤 개발자 계정 만들기
1. https://play.google.com/console 에서 가입 (등록비 25달러, 한 번만)
2. 개인 계정이면 신분증 확인 + 휴대폰 인증
3. **새 개인 계정은 정식 출시 전에 비공개 테스트가 필수**예요: 테스터 12명 이상이 14일 연속으로 앱을 설치해 두어야 해요. 가족·친구의 구글 계정 이메일을 미리 모아 두세요.

## 2단계 👤 앱 파일 만들기 (PWABuilder)
1. https://www.pwabuilder.com 에 `https://haryuldev.github.io/moa-cake/` 입력 → Start
2. **Package For Stores → Android → Generate Package**
3. 옵션
   - Package ID: `io.github.haryuldev.moacake`
   - App name: `모아의 케이크 만들기`, Short name: `모아 케이크`
   - Signing key: **Create new** (새 서명 키 만들기)
4. 내려받은 zip 안의 파일
   - `*.aab` — Play Console에 올리는 파일
   - `signing.keystore`, `signing-key-info.txt` — **절대 잃어버리면 안 되고, 남에게 보여 주면 안 돼요.** 클라우드 드라이브 등 안전한 곳에 두 군데 이상 보관하세요. (이 저장소에 올리지 마세요)
   - `assetlinks.json` — 3단계에서 써요

## 3단계 ✅+👤 사이트와 앱 연결 (주소창 없이 앱처럼 보이게)
- `assetlinks.json`은 **도메인 맨 위** `https://haryuldev.github.io/.well-known/assetlinks.json`에 있어야 해요. 지금 게임은 `/moa-cake/` 하위 폴더라서, 계정 이름과 같은 저장소 **`HaryulDev.github.io`** 를 하나 더 만들어 거기에 넣어요.
- 파일에 들어갈 지문(SHA-256)은 두 개예요.
  1. PWABuilder가 준 `assetlinks.json`(= 업로드 키 지문)
  2. Play Console → 앱 → **테스트 및 출시 → 설정 → 앱 서명** 에 나오는 "앱 서명 키 인증서"의 SHA-256 지문 (구글이 다시 서명하기 때문에 이것도 꼭 넣어야 해요)
- 두 지문을 알려 주시면 `HaryulDev.github.io` 저장소 만들기와 파일 올리기는 Claude가 해 드릴 수 있어요. 틀은 `store/assetlinks.json`에 있어요.
- 확인: https://developers.google.com/digital-asset-links/tools/generator 에서 사이트·패키지·지문을 넣고 Test statement

## 4단계 👤 Play Console에 앱 만들기
1. **앱 만들기**: 이름 `모아의 케이크 만들기`, 기본 언어 한국어, 앱/게임 → **게임**, 무료
2. **기본 스토어 등록정보**: `store/listing.md`의 글과 이미지들을 붙여 넣기
3. **앱 콘텐츠** (왼쪽 메뉴 아래): 개인정보처리방침 URL, 광고(없음), 앱 액세스 권한(제한 없음), 콘텐츠 등급 설문, 타겟층, 데이터 보안(수집 안 함), 정부 앱(아니요), 금융 기능(없음), 건강(아니요) — 답은 `store/listing.md` 아래쪽 참고
4. **테스트 → 비공개 테스트** 트랙 만들기 → 테스터 이메일 목록 추가 → `.aab` 업로드 → 검토 제출
5. 테스터들에게 참여 링크 보내기 → 14일 동안 설치 유지

## 5단계 👤 정식 출시
1. 14일 뒤 Play Console에서 **프로덕션 액세스 신청** (테스트 소감 몇 가지 질문에 답해요)
2. 승인되면 프로덕션 트랙에 같은 `.aab` 올려 출시 → 구글 검토 (보통 며칠)

## 출시 뒤 업데이트
- 게임 내용은 지금처럼 GitHub에 올리면 앱에 **자동으로 반영**돼요 (앱이 웹사이트를 띄우는 방식).
- 앱 이름·아이콘·패키지 설정을 바꿀 때만 PWABuilder로 새 `.aab`를 만들어(같은 서명 키 사용, 버전 코드 +1) 다시 올려요.

## 구글 검색에 나오게 하기
1. https://search.google.com/search-console → 속성 추가 → **URL 접두어** `https://haryuldev.github.io/moa-cake/`
2. 소유권 확인: "HTML 태그" 방식을 고르면 나오는 `<meta name="google-site-verification" ...>` 값을 알려 주시면 게임에 넣어 드려요
3. **Sitemaps** 메뉴에 `sitemap.xml` 제출
4. 게임에는 검색용 설명, 미리보기 이미지, 구조화 데이터(VideoGame)를 이미 넣어 두었어요.
