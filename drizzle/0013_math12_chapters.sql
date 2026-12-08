-- Class 12 Mathematics (Science Group): units of the new textbook (National Curriculum 2022-23), 10 units.
INSERT INTO "chapters" ("subject_id", "class_level", "number", "title")
SELECT s."id", '12', v.num, v.t
FROM (VALUES
    (1, 'Functions and Graphs'),
    (2, 'Limit, Continuity and Derivative'),
    (3, 'Integration'),
    (4, 'Differential Equations'),
    (5, 'Kinematics of Motion in a Straight Line'),
    (6, 'Analytical Geometry'),
    (7, 'Conic Section'),
    (8, 'Inverse Trigonometric Functions and Their Graphs'),
    (9, 'Solution of Trigonometric Equations'),
    (10, 'Numerical Methods')
) AS v(num, t)
CROSS JOIN "subjects" s
WHERE s."slug" = 'math'
  AND NOT EXISTS (SELECT 1 FROM "chapters" x WHERE x."subject_id" = s."id" AND x."class_level" = '12' AND x."number" = v.num);
