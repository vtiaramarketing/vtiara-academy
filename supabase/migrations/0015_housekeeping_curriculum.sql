-- Housekeeping Training: detailed curriculum (12 lessons, 20 hours after the Common Core) and per-module study notes.
-- No learner is enrolled yet, so the lessons are rebuilt. Safe to re-run.
delete from public.course_modules where course_id = (select id from public.courses where slug='housekeeping');
insert into public.course_modules (id, course_id, title, position) select '88b45336-524a-4684-ae1d-7f311b260263', id, 'H1 Cleaning basics and chemicals', 1 from public.courses where slug='housekeeping';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select 'ea337fab-86ed-434b-ab0b-8766fbeb92b7', '88b45336-524a-4684-ae1d-7f311b260263', id, 'Your role and what you must never do', 'Staff can describe their role and the things housekeeping must never do.', 30, 'Key points:
- Housekeeping protects patients: a missed step can spread infection
- Never touch used needles or blades, lasers or other devices, patient files; never enter a procedure room during a procedure without a nurse or doctor present
- Keep the cleaning log, washroom log and waste register; make fresh solution labelled with date and time
- Practice: role-card game: I do it, I call the nurse, or I stay away', 'text', 'published', true, 1 from public.courses where slug='housekeeping';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('ea337fab-86ed-434b-ab0b-8766fbeb92b7', 'Module 1 study notes (PDF)', 'pdf', '/resources/housekeeping/housekeeping-module-1-cleaning-basics-and-chemicals.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '0ef1a288-c995-4e7b-ad2a-d7f16c05a87b', '88b45336-524a-4684-ae1d-7f311b260263', id, 'Clean first, then disinfect', null, 45, 'Key points:
- Clean first, then disinfect: dirt blocks disinfectants
- Colour-coded cloths and mops: red for toilets and washroom floors, yellow for washbasins and taps, blue for treatment rooms and reception, green for pantry
- Never swap colours; wash and dry cloths and mop heads, store them by colour
- Practice: colour-sort cloths and mops against 12 areas', 'text', 'published', true, 2 from public.courses where slug='housekeeping';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('0ef1a288-c995-4e7b-ad2a-d7f16c05a87b', 'Module 1 study notes (PDF)', 'pdf', '/resources/housekeeping/housekeeping-module-1-cleaning-basics-and-chemicals.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select 'fdb4072f-33e8-4da5-a5ff-61d365b6c681', '88b45336-524a-4684-ae1d-7f311b260263', id, 'Chemical safety', null, 45, 'Key points:
- Read the label every time: use, dilution, contact time, protective equipment
- Never mix chemicals; bleach mixed with acids or ammonia products gives toxic gas
- Keep every bottle labelled; never pour chemicals into drink bottles
- Splash on skin or in eyes: rinse with running water and tell your supervisor
- Practice: identify 10 products from labels; match product to area', 'text', 'published', true, 3 from public.courses where slug='housekeeping';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('fdb4072f-33e8-4da5-a5ff-61d365b6c681', 'Module 1 study notes (PDF)', 'pdf', '/resources/housekeeping/housekeeping-module-1-cleaning-basics-and-chemicals.pdf');
insert into public.course_modules (id, course_id, title, position) select '63af7888-c478-4f1c-a6fb-0f29f56cfbea', id, 'H2 Disinfectants, room routines and spills', 2 from public.courses where slug='housekeeping';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '973347ee-d663-410d-a310-663dd6c27cfe', '63af7888-c478-4f1c-a6fb-0f29f56cfbea', id, 'Dilution and contact time', 'Staff can dilute correctly, clean a room in the right order and manage a spill.', 90, 'Key points:
- Dilution and contact time come from the product label; typical chlorine strengths 0.1% (1,000 ppm) for general surfaces and 1% (10,000 ppm) for blood or body-fluid spills; confirm with the branch policy
- Add the product to the water; measure, do not guess
- Make fresh solution each day and label it with date and time
- Practice: dilution exercise with measuring cups', 'text', 'published', true, 1 from public.courses where slug='housekeeping';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('973347ee-d663-410d-a310-663dd6c27cfe', 'Module 2 study notes (PDF)', 'pdf', '/resources/housekeeping/housekeeping-module-2-disinfectants-room-routines-and-spills.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '96202cec-1836-4a12-af7c-32fd8359eb9c', '63af7888-c478-4f1c-a6fb-0f29f56cfbea', id, 'Cleaning order and high-touch surfaces', null, 90, 'Key points:
- Clean to dirty, top to bottom, far to near; use two-bucket mopping
- High-touch surfaces first: door handles, switches, bed rails, trolley handles, chair arms, taps
- Put up a wet floor sign before mopping
- Practice: plan the cleaning order for the mock treatment room, then clean it', 'text', 'published', true, 2 from public.courses where slug='housekeeping';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('96202cec-1836-4a12-af7c-32fd8359eb9c', 'Module 2 study notes (PDF)', 'pdf', '/resources/housekeeping/housekeeping-module-2-disinfectants-room-routines-and-spills.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select 'a40979b6-8f37-4c28-a019-a0543bf8eab3', '63af7888-c478-4f1c-a6fb-0f29f56cfbea', id, 'Room turnover, end-of-day and washrooms', null, 90, 'Key points:
- Treatment room turnover between patients, target about 10 minutes (SOP-HK-01)
- End-of-day deep clean: fresh solution, all rooms, cloths washed, waste moved, cupboard locked
- Washrooms at least 3 times a day with red-code tools, logged (SOP-HK-03)
- Practice: timed cleaning of a mock treatment room (target 10 minutes)', 'text', 'published', true, 3 from public.courses where slug='housekeeping';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('a40979b6-8f37-4c28-a019-a0543bf8eab3', 'Module 2 study notes (PDF)', 'pdf', '/resources/housekeeping/housekeeping-module-2-disinfectants-room-routines-and-spills.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '13fe3a59-6e70-467b-a7b7-1e654f320c5c', '63af7888-c478-4f1c-a6fb-0f29f56cfbea', id, 'Spill response', null, 90, 'Key points:
- Keep people away and tell the nurse first (SOP-HK-04)
- Wear gloves and apron; cover, apply 1% solution for the contact time, scoop into the yellow bag, clean and disinfect, wash hands, record
- Never wipe a spill dry; never pick up broken glass or sharps; large spills are for the nurse
- Practice: spill drill with coloured water in groups of three', 'text', 'published', true, 4 from public.courses where slug='housekeeping';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('13fe3a59-6e70-467b-a7b7-1e654f320c5c', 'Module 2 study notes (PDF)', 'pdf', '/resources/housekeeping/housekeeping-module-2-disinfectants-room-routines-and-spills.pdf');
insert into public.course_modules (id, course_id, title, position) select '5e1c14f1-6d6c-4fdc-a98a-eeb835b8e6a2', id, 'H3 Biomedical waste, linen, procedure and laser rooms', 3 from public.courses where slug='housekeeping';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '807d71ef-c342-4931-a3a5-b522ffa05135', '5e1c14f1-6d6c-4fdc-a98a-eeb835b8e6a2', id, 'Biomedical waste colour bins', 'Staff separate waste correctly, handle linen safely and respect procedure and laser room rules.', 90, 'Key points:
- Yellow: soiled dressings, cotton, gauze, contaminated items, expired medicines; red: contaminated plastics such as tubing, syringes without needles, gloves
- White translucent puncture-proof container: needles and blades; blue box: glass vials and ampoules; black bag: general waste
- Housekeeping never handles needles or blades; if unsure which bin, ask the nurse
- Confirm current Biomedical Waste Management Rules, 2016 and your waste vendor''s instructions
- Practice: sort 30 items into bins', 'text', 'published', true, 1 from public.courses where slug='housekeeping';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('807d71ef-c342-4931-a3a5-b522ffa05135', 'Module 3 study notes (PDF)', 'pdf', '/resources/housekeeping/housekeeping-module-3-biomedical-waste-linen-procedure-and-laser-rooms.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '45269515-b911-4a70-a77f-27616a0b91ca', '5e1c14f1-6d6c-4fdc-a98a-eeb835b8e6a2', id, 'Handling and storing waste', null, 75, 'Key points:
- Never mix categories; fill bags only up to three-quarters; never press down a bag; never put hands inside; label with date and branch
- Keep a waste register; store in the locked waste room; hand over only to the authorised vendor
- Torn or leaking bag: keep people away and tell the nurse
- Practice: visit the waste room and read the register', 'text', 'published', true, 2 from public.courses where slug='housekeeping';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('45269515-b911-4a70-a77f-27616a0b91ca', 'Module 3 study notes (PDF)', 'pdf', '/resources/housekeeping/housekeeping-module-3-biomedical-waste-linen-procedure-and-laser-rooms.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '4e0f55c9-cbaf-41e4-a82a-e1b502bc0340', '5e1c14f1-6d6c-4fdc-a98a-eeb835b8e6a2', id, 'Linen', null, 75, 'Key points:
- Wear gloves, do not shake linen, bag soiled linen at the point of use and carry it in a closed bag
- Keep soiled and clean linen apart; clean linen on closed shelves off the floor
- Dropped clean linen counts as soiled
- Practice: remove, roll, bag and replace linen on a practice bed', 'text', 'published', true, 3 from public.courses where slug='housekeeping';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('4e0f55c9-cbaf-41e4-a82a-e1b502bc0340', 'Module 3 study notes (PDF)', 'pdf', '/resources/housekeeping/housekeeping-module-3-biomedical-waste-linen-procedure-and-laser-rooms.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '77de312f-f075-4a3b-a0b6-9a6d8205f71e', '5e1c14f1-6d6c-4fdc-a98a-eeb835b8e6a2', id, 'Procedure rooms and laser rooms', null, 120, 'Key points:
- Procedure room: enter only when no procedure is going on, or a nurse or doctor is present and says you may
- Laser room: enter only when the nurse says the device is off; never touch a device or move cables
- Never touch a loose needle or blade: stay away and call the nurse
- Never read or move patient files or screens
- Practice: scenario cards: laser door open, needle under the bed, loose cable', 'text', 'published', true, 4 from public.courses where slug='housekeeping';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('77de312f-f075-4a3b-a0b6-9a6d8205f71e', 'Module 3 study notes (PDF)', 'pdf', '/resources/housekeeping/housekeeping-module-3-biomedical-waste-linen-procedure-and-laser-rooms.pdf');
insert into public.course_modules (id, course_id, title, position) select 'ef94c00b-7d90-4a4c-a6f2-b77e802f601c', id, 'Supervised practice and sign-off', 4 from public.courses where slug='housekeeping';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '049567c6-a09f-409e-a74c-da871570d8ab', 'ef94c00b-7d90-4a4c-a6f2-b77e802f601c', id, 'Supervised practice and sign-off', '4 hours cleaning real rooms with a buddy using the checklists, then 2 hours knowledge test and practical check.', 360, 'Pass rule: 100% attendance, 80% on the knowledge test, all practical checklist items passed. Certificate: Hygiene Certificate, valid 12 months, then yearly refresher.', 'text', 'published', true, 1 from public.courses where slug='housekeeping';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('049567c6-a09f-409e-a74c-da871570d8ab', 'Module 4 study notes (PDF)', 'pdf', '/resources/housekeeping/housekeeping-module-4-supervised-practice-and-sign-off.pdf');
update public.lessons set body = transcript where course_id = (select id from public.courses where slug='housekeeping');
