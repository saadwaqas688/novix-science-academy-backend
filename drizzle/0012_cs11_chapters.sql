-- Class 11 Computer Science: units of the new textbook (National Curriculum 2022-23), 8 units.
INSERT INTO "chapters" ("subject_id", "class_level", "number", "title")
SELECT s."id", '11', v.num, v.t
FROM (VALUES
    (1, 'Computer Systems'),
    (2, 'Computational Thinking and Algorithms'),
    (3, 'Programming Fundamentals'),
    (4, 'Data and Analysis'),
    (5, 'Application of Computer Science'),
    (6, 'Impacts of Computing'),
    (7, 'Digital Literacy'),
    (8, 'Entrepreneurship in Digital Age')
) AS v(num, t)
CROSS JOIN "subjects" s
WHERE s."slug" = 'computer'
  AND NOT EXISTS (SELECT 1 FROM "chapters" x WHERE x."subject_id" = s."id" AND x."class_level" = '11' AND x."number" = v.num);
