# Edu Platform (Spring Boot + JPA + PostgreSQL)

Учебная платформа: курсы, модули, уроки, задания, тесты, записи студентов.

## Стек
Java 17, Spring Boot 3, Spring Data JPA, Hibernate, PostgreSQL, Testcontainers, Maven.

## Запуск (локально)
1) `docker compose up -d` (поднимет PostgreSQL: edu/edu)
2) `mvn spring-boot:run`
3) Демо-данные подхватятся из `data.sql`.

Переменные окружения:
- `DB_HOST` (default: `localhost`)
- `DB_PORT` (default: `5432`)
- `DB_NAME` (default: `edu`)
- `DB_USER` / `DB_PASSWORD` (default: `edu`)

## REST API (основное)
- `GET /api/users`
- `POST /api/users` — `{ "name": "...", "email": "...", "role": "STUDENT|TEACHER|ADMIN" }`
- `GET /api/courses`, `POST /api/courses`
- `POST /api/enrollments` — `{ "studentId": 2, "courseId": 1 }`
- `POST /api/assignments` — `{ "lessonId": 1, "title": "...", "description": "..." }`
- `POST /api/submissions` — `{ "assignmentId": 1, "studentId": 2, "content": "..." }`
- `PUT /api/submissions/{id}/grade` — `{ "score": 95, "feedback": "..." }`
- `POST /api/quizzes` / `.../question` / `.../option` / `.../submit`

## Тесты
- Интеграционные: `mvn test` (Testcontainers)
- Coverage: `target/site/jacoco/index.html`

## Архитектура
- `domain/` — сущности JPA (LAZY по умолчанию)
- `repo/` — Spring Data репозитории
- `service/` — бизнес-логика (транзакции)
- `controller/` — REST API + DTO + валидация
- `exception/` — обработка ошибок (`@ControllerAdvice`)
