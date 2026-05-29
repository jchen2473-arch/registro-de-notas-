-- Vaciar maestros y alumnos (sin borrar carreras/materias)
USE bd_usuarios;

START TRANSACTION;

-- Borrar notas primero (FK RESTRICT hacia notas_users/subjects)
DELETE g
FROM notas_grades g
JOIN notas_users u ON u.id = g.student_id
WHERE u.role IN ('teacher','student');

DELETE g
FROM notas_grades g
JOIN notas_users u ON u.id = g.updated_by
WHERE u.role IN ('teacher','student');

-- Borrar asignaciones de materias por maestro
DELETE ts
FROM teacher_subjects ts
JOIN notas_users u ON u.id = ts.teacher_id
WHERE u.role = 'teacher';

-- Finalmente borrar usuarios (credenciales se borran por FK ON DELETE CASCADE)
DELETE FROM notas_users
WHERE role IN ('teacher','student');

COMMIT;

