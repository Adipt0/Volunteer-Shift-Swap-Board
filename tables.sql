
-- 1. VOLUNTEER TABLE
CREATE TABLE VOLUNTEER (
    volunteer_id NUMBER PRIMARY KEY,
    volunteer_name VARCHAR2(100) NOT NULL,
    email VARCHAR2(100) UNIQUE NOT NULL,
    phone VARCHAR2(20)
);

-- 2. EVENT TABLE
CREATE TABLE EVENT (
    event_id NUMBER PRIMARY KEY,
    event_name VARCHAR2(100) NOT NULL,
    location VARCHAR2(100),
    event_date DATE NOT NULL
);

-- 3. COORDINATOR TABLE
CREATE TABLE COORDINATOR (
    coordinator_id NUMBER PRIMARY KEY,
    coordinator_name VARCHAR2(100) NOT NULL,
    email VARCHAR2(100) UNIQUE NOT NULL
);

-- 4. SHIFT TABLE
CREATE TABLE SHIFT (
    shift_id NUMBER PRIMARY KEY,
    event_id NUMBER NOT NULL,
    shift_name VARCHAR2(50),
    start_time DATE NOT NULL,
    end_time DATE NOT NULL,
    FOREIGN KEY (event_id) REFERENCES EVENT(event_id),
    CHECK (end_time > start_time)
);

-- 5. ASSIGNMENT TABLE
CREATE TABLE ASSIGNMENT (
    assignment_id NUMBER PRIMARY KEY,
    volunteer_id NUMBER NOT NULL,
    shift_id NUMBER NOT NULL UNIQUE,
    assigned_date DATE DEFAULT SYSDATE,
    FOREIGN KEY (volunteer_id)
        REFERENCES VOLUNTEER(volunteer_id),
    FOREIGN KEY (shift_id)
        REFERENCES SHIFT(shift_id)
);

-- 6. SWAP_REQUEST TABLE
CREATE TABLE SWAP_REQUEST (
    request_id NUMBER PRIMARY KEY,
    requester_assignment_id NUMBER NOT NULL,
    target_assignment_id NUMBER NOT NULL,
    request_date DATE DEFAULT SYSDATE,
    request_status VARCHAR2(20) DEFAULT 'PENDING',
    FOREIGN KEY (requester_assignment_id)
        REFERENCES ASSIGNMENT(assignment_id),
    FOREIGN KEY (target_assignment_id)
        REFERENCES ASSIGNMENT(assignment_id),
    CHECK (requester_assignment_id <> target_assignment_id),
    CHECK (request_status IN
        ('PENDING', 'APPROVED', 'REJECTED'))
);

-- 7. SWAP_APPROVAL TABLE
CREATE TABLE SWAP_APPROVAL (
    approval_id NUMBER PRIMARY KEY,
    request_id NUMBER NOT NULL UNIQUE,
    coordinator_id NUMBER NOT NULL,
    decision VARCHAR2(20) NOT NULL,
    decision_date DATE DEFAULT SYSDATE,
    FOREIGN KEY (request_id)
        REFERENCES SWAP_REQUEST(request_id),
    FOREIGN KEY (coordinator_id)
        REFERENCES COORDINATOR(coordinator_id),
    CHECK (decision IN ('APPROVED', 'REJECTED'))
);

-- 8. SHIFT_FULFILLMENT TABLE
CREATE TABLE SHIFT_FULFILLMENT (
    fulfillment_id NUMBER PRIMARY KEY,
    assignment_id NUMBER NOT NULL UNIQUE,
    volunteer_id NUMBER NOT NULL,
    completion_date DATE DEFAULT SYSDATE,
    completion_status VARCHAR2(20) DEFAULT 'COMPLETED',
    FOREIGN KEY (assignment_id)
        REFERENCES ASSIGNMENT(assignment_id),
    FOREIGN KEY (volunteer_id)
        REFERENCES VOLUNTEER(volunteer_id),
    CHECK (completion_status IN
        ('COMPLETED', 'INCOMPLETE'))
);

--DROP all tables
DROP TABLE SHIFT_FULFILLMENT CASCADE CONSTRAINTS PURGE;

DROP TABLE SWAP_APPROVAL CASCADE CONSTRAINTS PURGE;

DROP TABLE SWAP_REQUEST CASCADE CONSTRAINTS PURGE;

DROP TABLE ASSIGNMENT CASCADE CONSTRAINTS PURGE;

DROP TABLE SHIFT CASCADE CONSTRAINTS PURGE;

DROP TABLE COORDINATOR CASCADE CONSTRAINTS PURGE;

DROP TABLE EVENT CASCADE CONSTRAINTS PURGE;

DROP TABLE VOLUNTEER CASCADE CONSTRAINTS PURGE;