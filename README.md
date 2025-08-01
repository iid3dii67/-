# 📅 일정관리 앱 API 명세서

## 👤 1. 회원 기능

### ✅ 회원가입 (POST /api/users/signup)

- **설명**: 새로운 사용자를 등록합니다.

- **요청 Body**
```json
{
  "email": "user@example.com",
  "password": "securePassword",
  "name": "홍길동"
}
```

- **응답 Body**
```json
{
  "id": 1,
  "email": "user@example.com",
  "name": "홍길동",
  "createdAt": "2025-08-01T10:00:00"
}
```
### ✅ 로그인 (POST /api/users/login)

- **설명**: 로그인하여 JWT 토큰을 발급받습니다.

- **요청 Body**
```json
{
"email": "user@example.com",
"password": "securePassword"
}
```

- **응답 Body**
```json
{
"token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
}
```

## 📅 2. 캘린더(일정 그룹) 기능

- **Authorization**: Bearer {JWT 토큰}

### ✅ 캘린더 생성 (POST /api/calendars)

- **설명**: 새 캘린더를 생성합니다.

- **요청 Body**
```json
{
  "name": "개인 일정",
  "description": "내 개인 캘린더"
}
```

- **응답 Body**
```json
{
  "id": 1,
  "name": "개인 일정",
  "description": "내 개인 캘린더",
  "createdAt": "2025-08-01T10:05:00"
}
```

### ✅ 캘린더 목록 조회 (GET /api/calendars)

- **설명**: 로그인한 사용자의 모든 캘린더 목록을 조회합니다.

- **응답 Body**
```json
[
  {
    "id": 1,
    "name": "개인 일정",
    "description": "내 개인 캘린더"
  },
  {
    "id": 2,
    "name": "회사 일정",
    "description": "업무 관련 캘린더"
  }
]
```

## 🗓️ 3. 일정 기능

- **Authorization**: Bearer {JWT 토큰}

### ✅ 일정 생성 (POST /api/calendars/{calendarId}/events)

- **설명**: 특정 캘린더에 일정을 추가합니다.

- **요청 Body**
```json
{
  "title": "회의",
  "content": "프로젝트 회의",
  "startDateTime": "2025-08-05T14:00:00",
  "endDateTime": "2025-08-05T15:00:00",
  "location": "회의실 A"
}
```

- **응답 Body**
```json
{
  "id": 1,
  "title": "회의",
  "content": "프로젝트 회의",
  "startDateTime": "2025-08-05T14:00:00",
  "endDateTime": "2025-08-05T15:00:00",
  "location": "회의실 A"
}
```

### ✅ 일정 목록 조회 (GET /api/calendars/{calendarId}/events)

- **설명**: 특정 캘린더에 등록된 모든 일정을 조회합니다.

- **응답 Body**
```json
[
  {
    "id": 1,
    "title": "회의",
    "content": "프로젝트 회의",
    "startDateTime": "2025-08-05T14:00:00",
    "endDateTime": "2025-08-05T15:00:00",
    "location": "회의실 A"
  },
  {
    "id": 2,
    "title": "외근",
    "content": "고객사 방문",
    "startDateTime": "2025-08-06T09:00:00",
    "endDateTime": "2025-08-06T12:00:00",
    "location": "고객사"
  }
]
```

### ✅ 일정 상세 조회 (GET /api/calendars/{calendarId}/events/{eventId})

- **설명**: 특정 일정을 상세 조회합니다.

- **응답 Body**
```json
{
  "id": 1,
  "title": "회의",
  "content": "프로젝트 회의",
  "startDateTime": "2025-08-05T14:00:00",
  "endDateTime": "2025-08-05T15:00:00",
  "location": "회의실 A"
}
```

### ✅ 일정 수정 (PUT /api/calendars/{calendarId}/events/{eventId})

- **설명**: 특정 일정을 수정합니다.

- **요청 Body**
```json
{
  "title": "회의 (변경됨)",
  "content": "프로젝트 회의 내용 수정",
  "startDateTime": "2025-08-05T14:30:00",
  "endDateTime": "2025-08-05T15:30:00",
  "location": "회의실 B"
}
```

- **응답 Body**
```json
{
  "id": 1,
  "title": "회의 (변경됨)",
  "content": "프로젝트 회의 내용 수정",
  "startDateTime": "2025-08-05T14:30:00",
  "endDateTime": "2025-08-05T15:30:00",
  "location": "회의실 B"
}
```

### ✅ 일정 삭제 (DELETE /api/calendars/{calendarId}/events/{eventId})

- **설명**: 특정 일정을 삭제합니다.

- **응답 Body**
```json
{
  "message": "일정이 삭제되었습니다."
}
```


---

### ERD (Entity Relationship Diagram)

- User (회원)
    - id (PK)
    - email
    - password
    - name
    - createdAt

- Calendar (캘린더)
    - id (PK)
    - user_id (FK)
    - name
    - description
    - createdAt

- Event (일정)
    - id (PK)
    - calendar_id (FK)
    - title
    - content
    - startDateTime
    - endDateTime
    - location










