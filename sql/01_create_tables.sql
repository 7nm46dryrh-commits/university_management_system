CREATE TABLE academic_statuses (
    status_id   SERIAL PRIMARY KEY,
    status_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE faculties (
    faculty_id      SERIAL PRIMARY KEY,
    faculty_name    VARCHAR(100) NOT NULL UNIQUE,
    dean_name       VARCHAR(100)
);

CREATE TABLE departments (
    department_id   SERIAL PRIMARY KEY,
    faculty_id      INT NOT NULL REFERENCES faculties(faculty_id),
    department_name VARCHAR(100) NOT NULL,
    head_name       VARCHAR(100)
);

CREATE TABLE programs (
    program_id      SERIAL PRIMARY KEY,
    department_id   INT NOT NULL REFERENCES departments(department_id),
    program_name    VARCHAR(150) NOT NULL,
    degree_level    VARCHAR(30),
    duration_years  INT
);

CREATE TABLE groups (
    group_id        SERIAL PRIMARY KEY,
    program_id      INT NOT NULL REFERENCES programs(program_id),
    group_name      VARCHAR(20) NOT NULL UNIQUE,
    year_of_study   INT,
    start_year      INT
);

CREATE TABLE students (
    student_id      SERIAL PRIMARY KEY,
    group_id        INT NOT NULL REFERENCES groups(group_id),
    first_name      VARCHAR(50) NOT NULL,
    last_name       VARCHAR(50) NOT NULL,
    iin             CHAR(12) UNIQUE,
    email           VARCHAR(100) UNIQUE,
    phone           VARCHAR(20),
    birth_date      DATE,
    enrollment_date DATE DEFAULT CURRENT_DATE,
    status_id       INT DEFAULT 1 REFERENCES academic_statuses(status_id)
);

CREATE TABLE teachers (
    teacher_id      SERIAL PRIMARY KEY,
    department_id   INT NOT NULL REFERENCES departments(department_id),
    first_name      VARCHAR(50) NOT NULL,
    last_name       VARCHAR(50) NOT NULL,
    position        VARCHAR(50),
    email           VARCHAR(100) UNIQUE,
    hire_date       DATE
);

CREATE TABLE courses (
    course_id       SERIAL PRIMARY KEY,
    department_id   INT NOT NULL REFERENCES departments(department_id),
    course_code     VARCHAR(20) NOT NULL UNIQUE,
    course_name     VARCHAR(150) NOT NULL,
    credits         INT
);

CREATE TABLE semesters (
    semester_id     SERIAL PRIMARY KEY,
    semester_name   VARCHAR(50) NOT NULL,
    academic_year   VARCHAR(9) NOT NULL,
    start_date      DATE NOT NULL,
    end_date        DATE NOT NULL
);

CREATE TABLE enrollments (
    enrollment_id   SERIAL PRIMARY KEY,
    student_id      INT NOT NULL REFERENCES students(student_id),
    course_id       INT NOT NULL REFERENCES courses(course_id),
    semester_id     INT NOT NULL REFERENCES semesters(semester_id),
    status          VARCHAR(20) DEFAULT 'active',
    UNIQUE (student_id, course_id, semester_id)
);

CREATE TABLE grades (
    grade_id        SERIAL PRIMARY KEY,
    enrollment_id   INT NOT NULL REFERENCES enrollments(enrollment_id),
    grade_value     NUMERIC(5,1),
    exam_type       VARCHAR(20),
    grade_date      DATE DEFAULT CURRENT_DATE
);

CREATE TABLE classrooms (
    classroom_id    SERIAL PRIMARY KEY,
    building        VARCHAR(50) NOT NULL,
    room_number     VARCHAR(10) NOT NULL,
    capacity        INT,
    UNIQUE (building, room_number)
);

CREATE TABLE tuition_fees (
    fee_id          SERIAL PRIMARY KEY,
    program_id      INT NOT NULL REFERENCES programs(program_id),
    semester_id     INT NOT NULL REFERENCES semesters(semester_id),
    amount          NUMERIC(12,2) NOT NULL
);

CREATE TABLE payments (
    payment_id      SERIAL PRIMARY KEY,
    student_id      INT NOT NULL REFERENCES students(student_id),
    fee_id          INT NOT NULL REFERENCES tuition_fees(fee_id),
    amount_paid     NUMERIC(12,2) NOT NULL,
    payment_date    DATE DEFAULT CURRENT_DATE,
    status          VARCHAR(20) DEFAULT 'paid'
);
