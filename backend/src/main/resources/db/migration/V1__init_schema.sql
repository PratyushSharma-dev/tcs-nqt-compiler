CREATE TABLE questions (
    id                 BIGSERIAL PRIMARY KEY,
    question_number    INT          NOT NULL UNIQUE,
    slug               VARCHAR(120) NOT NULL UNIQUE,
    title              VARCHAR(200) NOT NULL,
    difficulty         VARCHAR(20)  NOT NULL,
    marks              INT          NOT NULL DEFAULT 15,
    topic              VARCHAR(100) NOT NULL,
    problem_statement  TEXT         NOT NULL,
    input_format       TEXT         NOT NULL,
    output_format      TEXT         NOT NULL,
    constraints_text   TEXT         NOT NULL,
    sample_input       TEXT         NOT NULL,
    sample_output      TEXT         NOT NULL,
    sample_explanation TEXT,
    time_limit_ms      INT          NOT NULL DEFAULT 2000,
    memory_limit_kb    INT          NOT NULL DEFAULT 262144,
    comparison_mode    VARCHAR(30)  NOT NULL DEFAULT 'TRIM_TRAILING',
    created_at         TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);

CREATE TABLE hidden_test_cases (
    id              BIGSERIAL PRIMARY KEY,
    question_id     BIGINT  NOT NULL REFERENCES questions(id) ON DELETE CASCADE,
    case_number     INT     NOT NULL,
    stdin_data      TEXT    NOT NULL,
    expected_output TEXT    NOT NULL,
    is_hidden       BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT uq_question_case_number UNIQUE (question_id, case_number)
);

CREATE TABLE exam_sessions (
    id               UUID         PRIMARY KEY,
    candidate_name   VARCHAR(120) NOT NULL,
    title            VARCHAR(200) NOT NULL,
    duration_minutes INT          NOT NULL DEFAULT 90,
    started_at       TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    ends_at          TIMESTAMPTZ  NOT NULL,
    submitted_at     TIMESTAMPTZ,
    status           VARCHAR(20)  NOT NULL DEFAULT 'ACTIVE',
    total_score      INT          NOT NULL DEFAULT 0,
    max_score        INT          NOT NULL DEFAULT 0
);

CREATE TABLE user_drafts (
    id           BIGSERIAL PRIMARY KEY,
    session_id   UUID        NOT NULL REFERENCES exam_sessions(id) ON DELETE CASCADE,
    question_id  BIGINT      NOT NULL REFERENCES questions(id) ON DELETE CASCADE,
    language_key VARCHAR(20) NOT NULL,
    source_code  TEXT        NOT NULL DEFAULT '',
    updated_at   TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT uq_session_question_lang UNIQUE (session_id, question_id, language_key)
);

CREATE TABLE submissions (
    id                 UUID             PRIMARY KEY,
    session_id         UUID             REFERENCES exam_sessions(id) ON DELETE SET NULL,
    question_id        BIGINT           NOT NULL REFERENCES questions(id) ON DELETE CASCADE,
    language_key       VARCHAR(20)      NOT NULL,
    language_id        INT              NOT NULL,
    source_code        TEXT             NOT NULL,
    verdict            VARCHAR(40)      NOT NULL,
    passed_count       INT              NOT NULL,
    total_count        INT              NOT NULL,
    compile_output     TEXT,
    stderr             TEXT,
    compile_time_ms    DOUBLE PRECISION NOT NULL DEFAULT 0,
    max_time_ms        DOUBLE PRECISION NOT NULL DEFAULT 0,
    total_time_ms      DOUBLE PRECISION NOT NULL DEFAULT 0,
    max_memory_kb      INT              NOT NULL DEFAULT 0,
    isolation_mode     VARCHAR(80),
    engine_mode        VARCHAR(40),
    reused_compilation BOOLEAN          NOT NULL DEFAULT FALSE,
    created_at         TIMESTAMPTZ      NOT NULL DEFAULT NOW()
);

CREATE TABLE submission_case_results (
    id            BIGSERIAL PRIMARY KEY,
    submission_id UUID             NOT NULL REFERENCES submissions(id) ON DELETE CASCADE,
    case_number   INT              NOT NULL,
    verdict       VARCHAR(40)      NOT NULL,
    time_ms       DOUBLE PRECISION NOT NULL DEFAULT 0,
    memory_kb     INT              NOT NULL DEFAULT 0,
    exit_code     INT,
    CONSTRAINT uq_submission_case UNIQUE (submission_id, case_number)
);

CREATE INDEX idx_hidden_tc_question ON hidden_test_cases(question_id, case_number);
CREATE INDEX idx_submissions_session_q ON submissions(session_id, question_id, created_at DESC);
CREATE INDEX idx_drafts_session ON user_drafts(session_id);
