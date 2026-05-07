# 🏋️ Workout Logger

> SwiftUI 기반 개인 운동 기록 및 시각화 앱

---

## 📌 앱 개요

사용자가 운동 종류, 세트 수, 반복 횟수, 중량을 기록하고 주간 통계 차트로 확인할 수 있는 개인 건강 관리 앱입니다.  
Firebase 연동으로 이메일 로그인 및 클라우드 데이터 저장을 지원합니다.

---

## 🛠️ 기술 스택

| 분류 | 기술 |
|------|------|
| **언어** | Swift |
| **UI 프레임워크** | SwiftUI |
| **차트** | Swift Charts |
| **백엔드** | Firebase Authentication, Firestore |
| **개발 환경** | Xcode, macOS |

---

## 📱 주요 기능

### 1. 🏠 홈 화면 (HomeView)
- 주간 운동 요약 차트 표시
- 목표 달성률 시각화
- 날짜별 운동량 한눈에 확인

### 2. ➕ 운동 등록 (AddWorkoutView)
- 날짜, 운동 종류, 세트 수, 반복 수, 중량 입력
- 저장 즉시 홈 화면 차트에 자동 반영

### 3. 📋 기록 리스트 (WorkoutListView)
- 저장된 운동 기록 날짜별 조회
- 개별 기록 삭제 기능

### 4. 🎯 주간 목표 설정
- 주간 목표 횟수 설정 (예: 주 4회)
- 달성률 자동 계산 및 UI 표시

### 5. 🔐 Firebase 로그인
- 이메일 기반 회원가입 및 로그인
- Firestore 클라우드 데이터 저장

---

## 🗂️ 파일 구조

```
WorkoutLogger/
├── Models/
│   └── DailyWorkoutStat.swift      # 날짜별 운동 데이터 모델
├── Views/
│   ├── HomeView.swift              # 홈 화면 (주간 차트)
│   ├── AddWorkoutView.swift        # 운동 등록 화면
│   └── WorkoutListView.swift       # 운동 기록 리스트
├── ViewModels/
│   └── WorkoutViewModel.swift      # 데이터 관리 및 비즈니스 로직
└── Extensions/
    └── Date+Extension.swift        # Date 확장 (startOfWeek 등)
```

---

## 📊 구현 내용

- `DailyWorkoutStat` 구조체로 날짜별 운동 데이터 모델링
- `Date().startOfWeek` 기반으로 주차 단위 묶음 및 요약 통계 생성
- 이번 주 vs 저번 주 평균 세트/볼륨 증감 비교 기능
- Swift Charts를 활용한 다양한 운동 데이터 시각화
- Firebase Authentication + Firestore 연동 클라우드 저장

---

## 🎓 개발 환경

- **과목**: iOS 프로그래밍 (한성대학교)
- **개발 기간**: 2024년
- **개발자**: 김도엽 (2071486)
