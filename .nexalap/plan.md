# 진행 (2026-12-15)

## 지금 단계
- 빠른 시작 — 개발 A(첫 화면, 샘플 데이터) 만듦, 사용자 실행 확인 대기
- 다음: 사용자 확인 → B 다듬기(테마) → DB 붙일지 결정(7-1)

## 서비스
| workflow | 상태 |
|---|---|
| attend/svcAttendSelect | 업로드·시험 성공(가짜 3행: 오늘·어제·그저께) |
| attend/svcAttendSave | 업로드·시험 성공(서버 지금 시각 1행) |

## 화면별 확인
| 화면 | 만듦 | 검사 | 프로토타입 |
|---|---|---|---|
| Base/AttendCheck.xfdl (출근 체크) | 손으로 작성(조립기 없음, 사용자 결정) | validate_xfdl·validate_project 오류 0, preview 스크립트 오류 0 | ㉰ |
| NexaFrame/frmTop·frmWork | 정적 메뉴로 변경(원본 백업: projects 밖 backup/AttendApp/2026-12-15) | 오류 0 | — |

## 프로토타입 한계
- [출근]/[퇴근]을 누르면 위 결과 칸에 서버의 지금 시각이 나오지만, 아래 목록은 늘 같은 샘플 3행(저장 안 됨)
- 조회 조건(WORK_DATE_FROM/TO)은 아직 쓰지 않음
- 같은 날 출근을 여러 번 눌러도 막지 않음(DB 단계에서 규칙 결정)

## 막힌 것
- nexalap_install_skill_harness 실패: Studio 설치본에 skill harness 폴더가 없음(ENOENT) → 조립기·asset_check.py 못 씀
- Node.js v16.17.0 — 조립기는 22 이상 필요
- environment.xml locale="ko_KR" 추가는 백업 없이 함(한 줄 추가)

## 사람 할 일
- Launch 후 화면 확인, Common UI 배포 완료 알림 확인
