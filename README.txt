사키의 시계탑 - GitHub Pages 배포 안내

1. ZIP 압축을 풉니다.
2. GitHub 저장소(repository)의 최상위에 index.html과 assets 폴더를 올립니다.
   (index.html이 assets 폴더 안으로 들어가지 않도록 주의하세요.)
3. 저장소 Settings → Pages → Build and deployment에서
   Deploy from a branch를 선택합니다.
4. Branch는 main, 폴더는 /(root)를 선택하고 Save를 누릅니다.
5. 잠시 기다리면 GitHub Pages 주소가 생성됩니다.

팬아트 등록 안내
- 현재 팬아트 등록 기능은 브라우저의 localStorage를 사용합니다.
- 등록한 그림은 등록한 기기의 해당 브라우저에만 저장되며, 다른 방문자에게 자동 공유되지 않습니다.
- 모든 방문자에게 팬아트를 공유하려면 데이터베이스/서버 또는 별도 업로드 서비스 연결이 필요합니다.

구성
- index.html : 홈페이지
- assets/ : 사키 일러스트
