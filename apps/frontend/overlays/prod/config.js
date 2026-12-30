// prod 환경 런타임 설정임 (ConfigMap이 /usr/share/nginx/html/config.js 를 덮어씀).
// 비밀값을 넣지 않음. 카카오 JS 키는 도메인 제한이 걸린 공개 키임.
window.__BANTTING_CONFIG__ = {
  env: 'prod',
  apiBaseUrl: '',
  kakaoJsKey: '',
}
