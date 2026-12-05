--Formating
SET LINESIZE 200
SET PAGESIZE 100
SET WRAP OFF
COLUMN volunteer_id FORMAT 9999
COLUMN volunteer_name FORMAT A25
COLUMN email FORMAT A30
COLUMN phone FORMAT A15
       
-- 1.Basic SELECT queries
--Display all volunteers
SELECT * FROM VOLUNTEER;

--Display all upcoming events
SELECT *
FROM EVENT
WHERE event_date >= SYSDATE
ORDER BY event_date;

--Find all shifts belonging to a particular event
SELECT *
FROM SHIFT
WHERE event_id = 101;

--Find volunteers and their assigned shifts
SELECT v.volunteer_name,
       s.shift_name,
       s.start_time,
       s.end_time
FROM VOLUNTEER v
JOIN ASSIGNMENT a
ON v.volunteer_id = a.volunteer_id
JOIN SHIFT s
ON a.shift_id = s.shift_id;

-- 2.JOIN queries
--Display event names, shift names, and assigned volunteers
SELECT e.event_name,
       s.shift_name,
       v.volunteer_name
FROM EVENT e
JOIN SHIFT s
ON e.event_id = s.event_id
JOIN ASSIGNMENT a
ON s.shift_id = a.shift_id
JOIN VOLUNTEER v
ON a.volunteer_id = v.volunteer_id;

--Display all swap requests with volunteer names
SELECT sr.request_id,
       v1.volunteer_name AS requesting_volunteer,
       v2.volunteer_name AS target_volunteer,
       sr.request_date,
       sr.request_status
FROM SWAP_REQUEST sr
JOIN ASSIGNMENT a1
ON sr.requester_assignment_id = a1.assignment_id
JOIN ASSIGNMENT a2
ON sr.target_assignment_id = a2.assignment_id
JOIN VOLUNTEER v1
ON a1.volunteer_id = v1.volunteer_id
JOIN VOLUNTEER v2
ON a2.volunteer_id = v2.volunteer_id;

--Display swap requests with coordinator decisions
SELECT sr.request_id,
       sr.request_status,
       c.coordinator_name,
       sa.decision,
       sa.decision_date
FROM SWAP_REQUEST sr
JOIN SWAP_APPROVAL sa
ON sr.request_id = sa.request_id
JOIN COORDINATOR c
ON sa.coordinator_id = c.coordinator_id;

-- 3.UPDATE queries
--Approve a pending swap request
--insert
INSERT INTO SWAP_APPROVAL
VALUES (503, 401, 1, 'APPROVED', SYSDATE);
--upadte
UPDATE SWAP_REQUEST
SET request_status = 'APPROVED'
WHERE request_id = 401;

--Exchange the two volunteers after approval
UPDATE ASSIGNMENT
SET volunteer_id = 2
WHERE assignment_id = 301;

UPDATE ASSIGNMENT
SET volunteer_id = 1
WHERE assignment_id = 302;

COMMIT;

-- 4.DELETE queries
--Delete a rejected swap request
DELETE FROM SWAP_APPROVAL
WHERE request_id = 403;

DELETE FROM SWAP_REQUEST
WHERE request_id = 403;

COMMIT;

-- 5.Aggregate and GROUP BY queries
--Count how many shifts each volunteer is assigned
SELECT v.volunteer_name,
       COUNT(a.assignment_id) AS total_shifts
FROM VOLUNTEER v
LEFT JOIN ASSIGNMENT a
ON v.volunteer_id = a.volunteer_id
GROUP BY v.volunteer_name;

--Count the number of shifts in each event
SELECT e.event_name,
       COUNT(s.shift_id) AS total_shifts
FROM EVENT e
LEFT JOIN SHIFT s
ON e.event_id = s.event_id
GROUP BY e.event_name;

--Find volunteers who completed the most shifts
SELECT v.volunteer_name,
       COUNT(sf.fulfillment_id) AS completed_shifts
FROM VOLUNTEER v
JOIN SHIFT_FULFILLMENT sf
ON v.volunteer_id = sf.volunteer_id
WHERE sf.completion_status = 'COMPLETED'
GROUP BY v.volunteer_name
ORDER BY completed_shifts DESC;

-- 6.Subqueries
--Find volunteers who have never been assigned a shift
SELECT volunteer_name
FROM VOLUNTEER
WHERE volunteer_id NOT IN (
    SELECT volunteer_id
    FROM ASSIGNMENT
);

--Find events that have no shifts
SELECT event_name
FROM EVENT
WHERE event_id NOT IN (
    SELECT event_id
    FROM SHIFT
);

--Find volunteers who have submitted swap requests
SELECT volunteer_name
FROM VOLUNTEER
WHERE volunteer_id IN (
    SELECT a.volunteer_id
    FROM ASSIGNMENT a
    JOIN SWAP_REQUEST sr
    ON a.assignment_id = sr.requester_assignment_id
);

-- 7.Important management queries
--Find all pending swap requests
SELECT *
FROM SWAP_REQUEST
WHERE request_status = 'PENDING';

--Find unassigned shifts
SELECT s.shift_id,
       e.event_name,
       s.shift_name,
       s.start_time
FROM SHIFT s
JOIN EVENT e
ON s.event_id = e.event_id
LEFT JOIN ASSIGNMENT a
ON s.shift_id = a.shift_id
WHERE a.assignment_id IS NULL;

--Display completed and incomplete shifts
SELECT v.volunteer_name,
       s.shift_name,
       sf.completion_status,
       sf.completion_date
FROM SHIFT_FULFILLMENT sf
JOIN ASSIGNMENT a
ON sf.assignment_id = a.assignment_id
JOIN SHIFT s
ON a.shift_id = s.shift_id
JOIN VOLUNTEER v
ON sf.volunteer_id = v.volunteer_id;

--Calculate the total completed shifts for each event
SELECT e.event_name,
       COUNT(sf.fulfillment_id) AS completed_shifts
FROM EVENT e
JOIN SHIFT s
ON e.event_id = s.event_id
JOIN ASSIGNMENT a
ON s.shift_id = a.shift_id
JOIN SHIFT_FULFILLMENT sf
ON a.assignment_id = sf.assignment_id
WHERE sf.completion_status = 'COMPLETED'
GROUP BY e.event_name;
