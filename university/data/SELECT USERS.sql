SELECT 'buildings' AS table, COUNT (*) FROM university.buildings
UNION ALL
SELECT 'classrooms' AS table, COUNT (*) FROM university.classrooms
UNION ALL
SELECT 'course_offerings' AS table, COUNT (*) FROM university.course_offerings
UNION ALL
SELECT 'courses' AS table, COUNT (*) FROM university.courses
UNION ALL
SELECT 'enrollments' AS table, COUNT (*) FROM university.enrollments
UNION ALL
SELECT 'faculties' AS table, COUNT (*) FROM university.faculties
UNION ALL
SELECT 'programs' AS table, COUNT (*) FROM university.programs
UNION ALL
SELECT 'programs_courses' AS table, COUNT (*) FROM university.programs_courses
UNION ALL
SELECT 'programs_students' AS table, COUNT (*) FROM university.programs_students
UNION ALL
SELECT 'roles' AS table, COUNT (*) FROM university.roles
UNION ALL
SELECT 'schedules' AS table, COUNT (*) FROM university.schedules
UNION ALL
SELECT 'users' AS table, COUNT (*) FROM university.users;

-- Obtener el nombre completo del estudiante, el nombre del curso
-- y el nombre del salón en el que está inscrito.

SELECT
    T5.first_name || ' ' || T5.last_name AS name,
    T2.name AS course,
    T3.name AS classroom

FROM university.course_offerings T1
INNER JOIN university.courses T2
    ON T1.course_id = T2.course_id
INNER JOIN university.classrooms T3
    ON T1.classroom_id = T3.classroom_id
INNER JOIN university.enrollments T4
    ON T4.course_offering_id = T1.course_offering_id
INNER JOIN university.users T5
    ON T4.user_id = T5.user_id;

-- Solo mostrar estudiantes que estén inscritos en al menos una oferta.
-- Ordenar por apellido del estudiante.
-- Tipo de JOIN: INNER
SELECT
    T1.last_name ||' '|| T1.first_name AS name,
    T2.course_offering_id AS ofertas_id

FROM university.users T1
INNER JOIN university.enrollments T2
    ON T1.user_id = T2.user_id
ORDER BY T1.last_name;

-- Obtener todos los cursos junto con el nombre de la facultad
-- que los ofrece y el programa académico al que pertenecen.
SELECT 
    T1.name AS name_course,
    T2.name AS name_faculty,
    T3.name AS name_programs

FROM university.courses T1
LEFT JOIN university.faculties T2
    ON T1.faculty_id = T2.faculty_id
LEFT JOIN university.programs T3
    ON T2.faculty_id = T3.faculty_id;


-- Incluir cursos aunque no estén asignados a ningún programa.
-- Ordenar por nombre de la facultad.
-- Tipo de JOIN: LEFT
--

-- Obtener el nombre completo del profesor, el nombre del curso
-- que dicta, el día de la semana y el horario de inicio y fin.
-- Solo mostrar ofertas que tengan profesor y horario asignado.
-- Ordenar por día de la semana y hora de inicio.
-- Tipo de JOIN: INNER
--

-- Obtener el nombre del edificio, el nombre del salón
-- y el nombre del curso que se dicta en cada salón.
-- Incluir todos los salones aunque no tengan ninguna
-- oferta de curso asignada.
-- Ordenar por nombre del edificio y luego por salón.
-- Tipo de JOIN: LEFT





