-- Biology subject + Class 9 Chapter 1 of the new textbook (National Curriculum 2022-23). More chapters can be added from the admin panel.
INSERT INTO "subjects" ("slug", "name", "color", "icon", "sort_order")
VALUES ('biology', 'Biology', '#16a34a', 'leaf', 5)
ON CONFLICT ("slug") DO NOTHING;
--> statement-breakpoint
INSERT INTO "chapters" ("subject_id", "class_level", "number", "title")
SELECT s."id", '9', v.num, v.t
FROM (VALUES (1, 'The Science of Biology')) AS v(num, t)
CROSS JOIN "subjects" s
WHERE s."slug" = 'biology'
  AND NOT EXISTS (SELECT 1 FROM "chapters" x WHERE x."subject_id" = s."id" AND x."class_level" = '9' AND x."number" = v.num);
