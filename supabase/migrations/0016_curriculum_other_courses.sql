-- Detailed curriculum and per-module study notes for: skin-therapist. No learner is enrolled yet, so lessons are rebuilt. Safe to re-run.
delete from public.course_modules where course_id = (select id from public.courses where slug='skin-therapist');
insert into public.course_modules (id, course_id, title, position) select '2475d4f3-eed7-44a2-8807-f2d222b8da26', id, 'S1 Skin and hair science', 1 from public.courses where slug='skin-therapist';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '17531c7e-456c-462b-8384-4c605df395da', '2475d4f3-eed7-44a2-8807-f2d222b8da26', id, 'Skin structure and types', 'Describe the layers and functions of the skin and name the skin types.', 360, 'Key points:
- The skin has three layers: epidermis, dermis and hypodermis
- The skin barrier keeps water in and germs out; harsh products and hot water damage it
- Skin types: normal, oily, dry, combination, sensitive; dry lacks oil, dehydrated lacks water
- You describe what you see; the doctor diagnoses', 'text', 'published', true, 1 from public.courses where slug='skin-therapist';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('17531c7e-456c-462b-8384-4c605df395da', 'Module 1 study notes (PDF)', 'pdf', '/resources/skin-therapist/skin-therapist-module-1-skin-and-hair-science.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select 'ea7606a5-d0e1-430b-aee0-d1caafee3b0c', '2475d4f3-eed7-44a2-8807-f2d222b8da26', id, 'The Fitzpatrick scale and sun protection', null, 360, 'Key points:
- Fitzpatrick types I to VI describe how skin reacts to sun; record the type on the chart
- Darker skin (IV to VI) is more prone to dark marks after irritation or treatment; the doctor sets the plan
- Use broad-spectrum sunscreen, reapply about every 2 hours outdoors
- Sunscreen is needed every day, including cloudy days', 'text', 'published', true, 2 from public.courses where slug='skin-therapist';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('ea7606a5-d0e1-430b-aee0-d1caafee3b0c', 'Module 1 study notes (PDF)', 'pdf', '/resources/skin-therapist/skin-therapist-module-1-skin-and-hair-science.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '331d553f-14d7-40df-95ab-a6675a1f5d8c', '2475d4f3-eed7-44a2-8807-f2d222b8da26', id, 'Acne, pigmentation and redness', null, 360, 'Key points:
- Acne comes from blocked oil openings; scrubbing and squeezing make it worse
- Pigmentation (melasma, dark marks, sun spots) darkens with sun; sunscreen is part of every plan
- Rosacea-type redness needs gentle handling: no hot steam or harsh scrubs without the doctor
- Describe, record and refer; never name a diagnosis or promise results', 'text', 'published', true, 3 from public.courses where slug='skin-therapist';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('331d553f-14d7-40df-95ab-a6675a1f5d8c', 'Module 1 study notes (PDF)', 'pdf', '/resources/skin-therapist/skin-therapist-module-1-skin-and-hair-science.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '67fdc985-9bdc-4bfa-93fd-934928357463', '2475d4f3-eed7-44a2-8807-f2d222b8da26', id, 'Other skin conditions and red flags', null, 360, 'Key points:
- Eczema, psoriasis and vitiligo do not spread; fungal, bacterial and viral infections can
- Red flags: changing mole, fast-spreading or blistering rash, pus, heat, swelling or fever
- Never treat skin with an active infection or unexplained rash; hold, record and call the doctor
- Disinfect fully after any patient with a rash or infection', 'text', 'published', true, 4 from public.courses where slug='skin-therapist';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('67fdc985-9bdc-4bfa-93fd-934928357463', 'Module 1 study notes (PDF)', 'pdf', '/resources/skin-therapist/skin-therapist-module-1-skin-and-hair-science.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '10edd107-2d84-4f40-bef3-a8c4d31d71d0', '2475d4f3-eed7-44a2-8807-f2d222b8da26', id, 'Hair and scalp science', null, 360, 'Key points:
- Hair grows from follicles in cycles: growing, transition, resting
- Losing 50 to 100 hairs a day is normal
- Common concerns include shedding after stress or illness, thinning, patches and dandruff; the doctor diagnoses
- Scalp infections and lice can spread', 'text', 'published', true, 5 from public.courses where slug='skin-therapist';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('10edd107-2d84-4f40-bef3-a8c4d31d71d0', 'Module 1 study notes (PDF)', 'pdf', '/resources/skin-therapist/skin-therapist-module-1-skin-and-hair-science.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '16679e9f-d1f5-4a6b-81fb-a17c0b96eaf0', '2475d4f3-eed7-44a2-8807-f2d222b8da26', id, 'Lifestyle, and why diagnosis is the doctor''s job', null, 360, 'Key points:
- Sleep, stress, food, sun, smoking and habits all affect skin and hair
- Therapists observe, record and assist; the doctor diagnoses, prescribes and changes plans
- Never promise results; say the doctor will examine and advise
- Advanced devices need Level 2', 'text', 'published', true, 6 from public.courses where slug='skin-therapist';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('16679e9f-d1f5-4a6b-81fb-a17c0b96eaf0', 'Module 1 study notes (PDF)', 'pdf', '/resources/skin-therapist/skin-therapist-module-1-skin-and-hair-science.pdf');
insert into public.course_modules (id, course_id, title, position) select '87ba4e89-77a3-4309-af5f-f790cedbff48', id, 'S2 Consultation support and documentation', 2 from public.courses where slug='skin-therapist';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '874d416b-b806-4b3a-b7cb-5580829cd45b', '87ba4e89-77a3-4309-af5f-f790cedbff48', id, 'Intake and contraindication checks', 'Take a complete intake and spot contraindications.', 400, 'Key points:
- Ask every patient the same intake questions and write the answers in their own words
- Check allergies, medicines, health, scarring history, pregnancy and recent sun or procedures
- You raise the flag; the doctor decides; if unsure, do not start
- Active infection or unexplained rash: hold treatment', 'text', 'published', true, 1 from public.courses where slug='skin-therapist';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('874d416b-b806-4b3a-b7cb-5580829cd45b', 'Module 2 study notes (PDF)', 'pdf', '/resources/skin-therapist/skin-therapist-module-2-consultation-support-and-documentation.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select 'c8311793-08f3-4d4e-b779-b5aab864426d', '87ba4e89-77a3-4309-af5f-f790cedbff48', id, 'Expectations, consent and photos', null, 400, 'Key points:
- Set honest expectations; never promise or guarantee
- Consent: explain in plain words, teach-back, signed form, patient may stop at any time
- Photos only with written consent, standard light and angles, no filters
- Photos are stored in the clinic system only', 'text', 'published', true, 2 from public.courses where slug='skin-therapist';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('c8311793-08f3-4d4e-b779-b5aab864426d', 'Module 2 study notes (PDF)', 'pdf', '/resources/skin-therapist/skin-therapist-module-2-consultation-support-and-documentation.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '9b69a874-7e42-48ff-9b8b-7c56892a58e7', '87ba4e89-77a3-4309-af5f-f790cedbff48', id, 'Handing the case to the doctor', null, 400, 'Key points:
- A handover has four parts: who and why, background, what you saw, what you need
- Record facts, not diagnoses; correct with one line and your initials
- Escalate red flags, reactions, unwell patients and any doubt immediately
- Records are legal documents: date, time and sign', 'text', 'published', true, 3 from public.courses where slug='skin-therapist';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('9b69a874-7e42-48ff-9b8b-7c56892a58e7', 'Module 2 study notes (PDF)', 'pdf', '/resources/skin-therapist/skin-therapist-module-2-consultation-support-and-documentation.pdf');
insert into public.course_modules (id, course_id, title, position) select '9f0af8c2-9512-4777-96a8-3e529bfedebf', id, 'S3 Facials and skin treatments', 3 from public.courses where slug='skin-therapist';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select 'b1d64b95-1f06-436d-8e67-75506fbb85db', '9f0af8c2-9512-4777-96a8-3e529bfedebf', id, 'Set-up and hygiene', 'Set up a clean room and tray and keep products free from contamination.', 900, 'Key points:
- Clean the room, couch and tray before the patient arrives; check expiry and labels
- Hand hygiene and gloves; single-use items once only; use a spatula, never double-dip
- Sharps in the white container; waste in the colour-coded bins
- Patch test when asked and record the result', 'text', 'published', true, 1 from public.courses where slug='skin-therapist';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('b1d64b95-1f06-436d-8e67-75506fbb85db', 'Module 3 study notes (PDF)', 'pdf', '/resources/skin-therapist/skin-therapist-module-3-facials-and-skin-treatments.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '6ab3332f-c132-4a9b-826b-fadb5d378b3f', '9f0af8c2-9512-4777-96a8-3e529bfedebf', id, 'Facial steps', null, 900, 'Key points:
- Standard facial order: check, protect, cleanse, analyse, exfoliate, extract if signed off, massage, mask, serum and moisturiser, sunscreen, record
- Adjust gently for oily, dry, sensitive and pigmented skin
- Stop and call the doctor for persistent stinging, severe redness, swelling, blisters, faintness
- Never squeeze inflamed pimples', 'text', 'published', true, 2 from public.courses where slug='skin-therapist';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('6ab3332f-c132-4a9b-826b-fadb5d378b3f', 'Module 3 study notes (PDF)', 'pdf', '/resources/skin-therapist/skin-therapist-module-3-facials-and-skin-treatments.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '52c9ee5b-d311-4933-8ae2-bef420a22a3f', '9f0af8c2-9512-4777-96a8-3e529bfedebf', id, 'Assisting peels and microneedling', null, 900, 'Key points:
- Peels and microneedling are done by the doctor or nurse; you assist
- New sterile needle cartridge every time; sharps in the white container
- Watch the patient, report pain or change at once, never change settings
- Record, give written aftercare and book the review', 'text', 'published', true, 3 from public.courses where slug='skin-therapist';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('52c9ee5b-d311-4933-8ae2-bef420a22a3f', 'Module 3 study notes (PDF)', 'pdf', '/resources/skin-therapist/skin-therapist-module-3-facials-and-skin-treatments.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '6cb75c9c-e2db-4533-9cfc-37c8795a9e53', '9f0af8c2-9512-4777-96a8-3e529bfedebf', id, 'Standard facial and practice', null, 900, 'Key points:
- Practise full facials to SOP-T-01 under supervision and log each one
- Reaction: stop, stay, call the doctor, apply nothing unordered, record (SOP-T-02)
- Lip or face swelling or trouble breathing: call the emergency response at once
- Logbook minimums include 40 facials; every entry signed', 'text', 'published', true, 4 from public.courses where slug='skin-therapist';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('6cb75c9c-e2db-4533-9cfc-37c8795a9e53', 'Module 3 study notes (PDF)', 'pdf', '/resources/skin-therapist/skin-therapist-module-3-facials-and-skin-treatments.pdf');
insert into public.course_modules (id, course_id, title, position) select '090b5a82-86b7-4bea-ad85-ffcd33b0158b', id, 'S4 Hair and scalp treatments', 4 from public.courses where slug='skin-therapist';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '748cbec3-127a-4df6-9929-bfd4e075cd6a', '090b5a82-86b7-4bea-ad85-ffcd33b0158b', id, 'Scalp analysis', 'Carry out and record a scalp analysis.', 800, 'Key points:
- Take history: how long, where, hair care, products, past treatments, recent illness or stress
- Examine in a standard order with good light and gloves; photos with consent
- You describe and record; the doctor does the pull test and orders tests
- Hand over in plain words', 'text', 'published', true, 1 from public.courses where slug='skin-therapist';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('748cbec3-127a-4df6-9929-bfd4e075cd6a', 'Module 4 study notes (PDF)', 'pdf', '/resources/skin-therapist/skin-therapist-module-4-hair-and-scalp-treatments.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '4a8d42db-03f5-4fe1-a61d-ff1e1505cdb6', '090b5a82-86b7-4bea-ad85-ffcd33b0158b', id, 'Scalp treatments', null, 800, 'Key points:
- Scalp cleansing and massage are routine; medicated products only as ordered
- Protect eyes and ears, use clean and single-use items, time the product
- Never treat a scalp with infection, open sores or lice; tell the doctor
- Reaction: stop, rinse, call, record (SOP-T-02)', 'text', 'published', true, 2 from public.courses where slug='skin-therapist';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('4a8d42db-03f5-4fe1-a61d-ff1e1505cdb6', 'Module 4 study notes (PDF)', 'pdf', '/resources/skin-therapist/skin-therapist-module-4-hair-and-scalp-treatments.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select 'c93c40a0-0672-4228-b28b-110348426f46', '090b5a82-86b7-4bea-ad85-ffcd33b0158b', id, 'Assisting mesotherapy and PRP', null, 800, 'Key points:
- The doctor performs mesotherapy and PRP; you prepare, label, assist and watch the patient
- Label tubes with two identifiers; never mix patients'' items
- Sharps straight into the white container; report any needle-stick at once
- Faint or unwell patient: lie down, call the nurse or doctor', 'text', 'published', true, 3 from public.courses where slug='skin-therapist';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('c93c40a0-0672-4228-b28b-110348426f46', 'Module 4 study notes (PDF)', 'pdf', '/resources/skin-therapist/skin-therapist-module-4-hair-and-scalp-treatments.pdf');
insert into public.course_modules (id, course_id, title, position) select '4a141727-cb88-49d1-b565-a7d68e31fdab', id, 'S5 Devices and laser safety', 5 from public.courses where slug='skin-therapist';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '5644bf0e-f35a-4ed6-9281-f6b836c184aa', '4a141727-cb88-49d1-b565-a7d68e31fdab', id, 'Light and skin', 'Explain in simple words how light treatments work.', 800, 'Key points:
- Light treatments use a wavelength absorbed by a target: pigment, blood or water
- Darker skin is at higher risk of burns and marks; the doctor sets the plan
- Level 1 assists; the doctor sets and runs the device; advanced devices need Level 2
- Record skin type and recent sun', 'text', 'published', true, 1 from public.courses where slug='skin-therapist';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('5644bf0e-f35a-4ed6-9281-f6b836c184aa', 'Module 5 study notes (PDF)', 'pdf', '/resources/skin-therapist/skin-therapist-module-5-devices-and-laser-safety.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select 'f02f4973-b276-4f22-8173-8a1b173ac0da', '4a141727-cb88-49d1-b565-a7d68e31fdab', id, 'Laser safety', null, 800, 'Key points:
- Hazards: eye injury, burns, fire, plume, electrical
- Only the trained operator uses the device; everyone wears matching eyewear; door sign on and door closed
- No reflective items; alcohol must dry before the laser
- Tell the laser safety officer about near misses', 'text', 'published', true, 2 from public.courses where slug='skin-therapist';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('f02f4973-b276-4f22-8173-8a1b173ac0da', 'Module 5 study notes (PDF)', 'pdf', '/resources/skin-therapist/skin-therapist-module-5-devices-and-laser-safety.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '394f7676-319b-4402-9cae-8fb15afa75fd', '4a141727-cb88-49d1-b565-a7d68e31fdab', id, 'Daily checks and reactions', null, 800, 'Key points:
- Daily check: cables, handpiece, cooling, eyewear, door sign, fire safety; sign the log
- Do not use a faulty device; report it
- Blistering, whitening, dark marks or severe pain: stop, call the doctor, record
- Lip or face swelling, wheeze or faintness: call the emergency response', 'text', 'published', true, 3 from public.courses where slug='skin-therapist';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('394f7676-319b-4402-9cae-8fb15afa75fd', 'Module 5 study notes (PDF)', 'pdf', '/resources/skin-therapist/skin-therapist-module-5-devices-and-laser-safety.pdf');
insert into public.course_modules (id, course_id, title, position) select '3299a878-447d-4779-b343-ffe8801070f9', id, 'S6 Products and aftercare', 6 from public.courses where slug='skin-therapist';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '62c46296-8fdc-4a0b-bdd9-2fcb455c59bd', '3299a878-447d-4779-b343-ffe8801070f9', id, 'Common actives and sunscreen', 'Explain common skincare actives in plain words.', 360, 'Key points:
- Moisturisers, exfoliating acids, retinoids, vitamin C and niacinamide are common actives with different benefits and side effects
- Retinoids and acids increase sun sensitivity; use sunscreen
- Prescription medicines are for the doctor
- Broad-spectrum sunscreen every day, reapplied outdoors', 'text', 'published', true, 1 from public.courses where slug='skin-therapist';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('62c46296-8fdc-4a0b-bdd9-2fcb455c59bd', 'Module 6 study notes (PDF)', 'pdf', '/resources/skin-therapist/skin-therapist-module-6-products-and-aftercare.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select 'ba281a19-3068-4768-90aa-9cefdfd6ca2d', '3299a878-447d-4779-b343-ffe8801070f9', id, 'Aftercare and reactions', null, 360, 'Key points:
- Aftercare: sun protection, gentle care, do not pick, avoid heat and make-up as advised
- Call the clinic for worsening pain, blisters, pus, fever, spreading redness or swelling
- Lip or face swelling, trouble breathing or faintness: emergency
- Give written aftercare, the clinic number and the review date; record it', 'text', 'published', true, 2 from public.courses where slug='skin-therapist';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('ba281a19-3068-4768-90aa-9cefdfd6ca2d', 'Module 6 study notes (PDF)', 'pdf', '/resources/skin-therapist/skin-therapist-module-6-products-and-aftercare.pdf');
insert into public.course_modules (id, course_id, title, position) select 'dd4999d6-f06e-4dec-9d01-f00901ef2b52', id, 'Supervised practice, logbook and exams', 7 from public.courses where slug='skin-therapist';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '7db63ee1-4e51-4b44-8201-251983a538cc', 'dd4999d6-f06e-4dec-9d01-f00901ef2b52', id, 'Supervised practice, logbook and exams', '40 hours of supervised floor practice and 16 hours of revision and exams.', 3360, 'Assessment: knowledge test 1 (skin, hair, consultation) 40 MCQ in 60 minutes; knowledge test 2 (devices, safety, products) 30 MCQ in 45 minutes; both pass at 80%. Practical exam: facial, scalp analysis and a mock consultation, observed live; every critical item must be passed. Patient-safety check: contraindication scenario, reaction scenario and PPE, 100%.
Logbook minimums before Level 1: supervised facials 40; scalp analyses 20; hair or scalp treatments 15; consultations documented 30; device assists (no independent use) 20.', 'text', 'published', true, 1 from public.courses where slug='skin-therapist';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('7db63ee1-4e51-4b44-8201-251983a538cc', 'Module 7 study notes (PDF)', 'pdf', '/resources/skin-therapist/skin-therapist-module-7-supervised-practice-logbook-and-exams.pdf');
update public.lessons set body = transcript where course_id = (select id from public.courses where slug='skin-therapist');
-- Detailed curriculum and per-module study notes for: staff-nurse. No learner is enrolled yet, so lessons are rebuilt. Safe to re-run.
delete from public.course_modules where course_id = (select id from public.courses where slug='staff-nurse');
insert into public.course_modules (id, course_id, title, position) select '85c507fa-d663-47a8-a659-e0e5f36ade32', id, 'N1 Sterilisation and instrument processing', 1 from public.courses where slug='staff-nurse';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '76550dad-18d5-4ee6-85f5-c3fa45428c23', '85c507fa-d663-47a8-a659-e0e5f36ade32', id, 'Item risk levels', 'Classify items by infection risk and choose the right level of processing.', 240, 'Key points:
- Critical items touch blood or broken skin: single-use or sterilise
- Semi-critical items touch mucous membranes: high-level disinfection or sterilisation
- Non-critical items touch intact skin: clean and disinfect
- Never reprocess single-use items; when unsure, treat as higher risk', 'text', 'published', true, 1 from public.courses where slug='staff-nurse';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('76550dad-18d5-4ee6-85f5-c3fa45428c23', 'Module 1 study notes (PDF)', 'pdf', '/resources/staff-nurse/staff-nurse-module-1-sterilisation-and-instrument-processing.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '1c3918a6-d544-4ea1-9fba-bace7a74c22e', '85c507fa-d663-47a8-a659-e0e5f36ade32', id, 'From dirty to sterile', null, 240, 'Key points:
- Order: point of use, transport, PPE, clean, rinse and dry, inspect, pack, sterilise, store
- Dirty to clean in one direction; PPE, no bare hands on sharps
- Open hinged instruments and brush joints; remove damaged items
- Report needle-sticks at once', 'text', 'published', true, 2 from public.courses where slug='staff-nurse';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('1c3918a6-d544-4ea1-9fba-bace7a74c22e', 'Module 1 study notes (PDF)', 'pdf', '/resources/staff-nurse/staff-nurse-module-1-sterilisation-and-instrument-processing.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '7d6de9a1-6108-42b9-b3e6-5bf7b7fca854', '85c507fa-d663-47a8-a659-e0e5f36ade32', id, 'Steam sterilisation and load logs', null, 240, 'Key points:
- Load loosely; do not open the door mid-cycle; check readout every cycle
- Chemical indicator in and on every pack; biological indicator on the SOP schedule
- Failed indicator: do not use the load; tell the infection-control lead
- Wet, torn or out-of-date packs are never used; keep a load log', 'text', 'published', true, 3 from public.courses where slug='staff-nurse';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('7d6de9a1-6108-42b9-b3e6-5bf7b7fca854', 'Module 1 study notes (PDF)', 'pdf', '/resources/staff-nurse/staff-nurse-module-1-sterilisation-and-instrument-processing.pdf');
insert into public.course_modules (id, course_id, title, position) select '1f8122cb-dd62-4929-bb8b-a94269cef98e', id, 'N2 Documentation, consent and photos', 2 from public.courses where slug='staff-nurse';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '577afa5e-9e1e-4509-a674-6b7ee6c255e7', '1f8122cb-dd62-4929-bb8b-a94269cef98e', id, 'The patient chart', 'Keep a clear, correct and complete patient chart.', 180, 'Key points:
- The chart holds identity, history, allergies, orders, consent, notes, vitals and aftercare
- Confirm two identifiers before any procedure, medicine or sample (SOP-N-01)
- Sign, date and time every entry; correct with one line and initials
- Never alter or backdate records', 'text', 'published', true, 1 from public.courses where slug='staff-nurse';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('577afa5e-9e1e-4509-a674-6b7ee6c255e7', 'Module 2 study notes (PDF)', 'pdf', '/resources/staff-nurse/staff-nurse-module-2-documentation-consent-and-photos.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '31a2d160-3891-429e-8e9a-5aaed0b07b12', '1f8122cb-dd62-4929-bb8b-a94269cef98e', id, 'Consent, photos and incident forms', null, 180, 'Key points:
- Valid consent is informed, written, signed and dated before the procedure; patients can withdraw
- Photos only with written consent, in the clinic system
- Report incidents and near misses the same day; facts, not blame
- Privacy: share only with those involved in care', 'text', 'published', true, 2 from public.courses where slug='staff-nurse';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('31a2d160-3891-429e-8e9a-5aaed0b07b12', 'Module 2 study notes (PDF)', 'pdf', '/resources/staff-nurse/staff-nurse-module-2-documentation-consent-and-photos.pdf');
insert into public.course_modules (id, course_id, title, position) select '8c1a0e21-2269-4062-a890-84ccaed21463', id, 'N3 Medication handling', 3 from public.courses where slug='staff-nurse';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select 'ebd40bf2-47d6-4c23-81de-3528a9f6524f', '8c1a0e21-2269-4062-a890-84ccaed21463', id, 'Medication safety', 'Apply the medication checks every time.', 160, 'Key points:
- Check right patient, medicine, dose, route, time and documentation; read the label three times
- Only give what is ordered; check allergies and expiry
- Label every syringe and container; never use unlabelled ones; never share single-dose vials
- Report errors at once', 'text', 'published', true, 1 from public.courses where slug='staff-nurse';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('ebd40bf2-47d6-4c23-81de-3528a9f6524f', 'Module 3 study notes (PDF)', 'pdf', '/resources/staff-nurse/staff-nurse-module-3-medication-handling.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select 'a8e0c870-dc7c-406d-85d2-2ed0770e478c', '8c1a0e21-2269-4062-a890-84ccaed21463', id, 'Storage and cold chain', null, 160, 'Key points:
- Store medicines locked, clean and dry; remove expired stock
- Fridge 2 to 8 degrees; record min and max at least twice a day
- Out-of-range fridge: do not use, quarantine, tell the doctor and record
- No food in the medicine fridge', 'text', 'published', true, 2 from public.courses where slug='staff-nurse';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('a8e0c870-dc7c-406d-85d2-2ed0770e478c', 'Module 3 study notes (PDF)', 'pdf', '/resources/staff-nurse/staff-nurse-module-3-medication-handling.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '5f8d48fb-79ee-4434-9527-8829eb8b3d67', '8c1a0e21-2269-4062-a890-84ccaed21463', id, 'Topical anaesthetics and the emergency tray', null, 160, 'Key points:
- Apply topical anaesthetic only as ordered: product, amount, area and time
- Too much can be toxic: tingling mouth, metallic taste, dizziness, drowsiness; stop and call the doctor
- Emergency tray checked weekly and after use; in date and complete
- Know where the tray is and what is on it', 'text', 'published', true, 3 from public.courses where slug='staff-nurse';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('5f8d48fb-79ee-4434-9527-8829eb8b3d67', 'Module 3 study notes (PDF)', 'pdf', '/resources/staff-nurse/staff-nurse-module-3-medication-handling.pdf');
insert into public.course_modules (id, course_id, title, position) select 'f1a734b6-170d-4234-b189-60cfdcc61971', id, 'N4 Clinic procedures and assisting', 4 from public.courses where slug='staff-nurse';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '97d8ecfc-d770-44e4-81b5-c94e9b245e98', 'f1a734b6-170d-4234-b189-60cfdcc61971', id, 'Room set-up and patient preparation', 'Prepare the room, tray and patient with the pre-procedure checklist (SOP-N-01).', 400, 'Key points:
- Use the pre-procedure checklist: identity, procedure and site, consent, allergies, orders, equipment, emergency tray
- Aseptic technique: hand hygiene, gloves, no reaching over the field, replace anything contaminated
- Explain, reassure, protect privacy and keep the patient comfortable
- Do not start until every check is complete', 'text', 'published', true, 1 from public.courses where slug='staff-nurse';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('97d8ecfc-d770-44e4-81b5-c94e9b245e98', 'Module 4 study notes (PDF)', 'pdf', '/resources/staff-nurse/staff-nurse-module-4-clinic-procedures-and-assisting.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select 'da92eff6-5b4c-413f-99a9-5aea432cca8c', 'f1a734b6-170d-4234-b189-60cfdcc61971', id, 'Assisting procedures', null, 400, 'Key points:
- Assist without breaking sterility; know the steps
- Watch the patient throughout; report pallor, sweating, faintness or pain at once
- Label specimens in front of the patient with two identifiers, site, date and time
- Record times, medicines and batch numbers', 'text', 'published', true, 2 from public.courses where slug='staff-nurse';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('da92eff6-5b4c-413f-99a9-5aea432cca8c', 'Module 4 study notes (PDF)', 'pdf', '/resources/staff-nurse/staff-nurse-module-4-clinic-procedures-and-assisting.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select 'f10d808e-904c-40b4-a4cc-d1620c56e74b', 'f1a734b6-170d-4234-b189-60cfdcc61971', id, 'Dressings, monitoring and sharps', null, 400, 'Key points:
- Apply dressings as ordered; watch for infection signs and tell the doctor
- Monitor after procedures; discharge only when the doctor says so, with aftercare and the contact number
- Dispose of sharps yourself in the white container; never recap, bend or pass by hand
- Needle-stick: bleed, wash, tell the doctor, follow the exposure SOP', 'text', 'published', true, 3 from public.courses where slug='staff-nurse';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('f10d808e-904c-40b4-a4cc-d1620c56e74b', 'Module 4 study notes (PDF)', 'pdf', '/resources/staff-nurse/staff-nurse-module-4-clinic-procedures-and-assisting.pdf');
insert into public.course_modules (id, course_id, title, position) select 'cf63517c-68ff-4c6b-916d-6c70844c0b1d', id, 'N5 Emergencies and reactions', 5 from public.courses where slug='staff-nurse';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '3d58243f-9bd5-4ed8-b1c6-2cc290a7bd96', 'cf63517c-68ff-4c6b-916d-6c70844c0b1d', id, 'Vital signs and when to call the doctor', 'Measure vital signs and know when to call the doctor.', 320, 'Key points:
- Vital signs: pulse, breathing rate, blood pressure, oxygen, temperature
- Adult guides: pulse 60 to 100, breathing 12 to 20, oxygen 95% or above; the doctor sets call criteria
- Call the doctor for unwell appearance, numbers outside criteria, chest pain, swelling or if you are worried
- Record numbers, time and action', 'text', 'published', true, 1 from public.courses where slug='staff-nurse';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('3d58243f-9bd5-4ed8-b1c6-2cc290a7bd96', 'Module 5 study notes (PDF)', 'pdf', '/resources/staff-nurse/staff-nurse-module-5-emergencies-and-reactions.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select 'c5d15350-8e1a-446a-b413-647b948c7d83', 'cf63517c-68ff-4c6b-916d-6c70844c0b1d', id, 'Basic life support', null, 320, 'Key points:
- Safe scene, check response, call for help, check breathing for up to 10 seconds
- Compressions at 100 to 120 a minute, 5 to 6 cm deep, 30 compressions to 2 breaths
- Use the AED as soon as it arrives; swap rescuers every 2 minutes
- BLS certificate renewed every year', 'text', 'published', true, 2 from public.courses where slug='staff-nurse';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('c5d15350-8e1a-446a-b413-647b948c7d83', 'Module 5 study notes (PDF)', 'pdf', '/resources/staff-nurse/staff-nurse-module-5-emergencies-and-reactions.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '65920abe-2015-4f11-b21b-e01fa861affc', 'cf63517c-68ff-4c6b-916d-6c70844c0b1d', id, 'Anaphylaxis and other emergencies', null, 320, 'Key points:
- Anaphylaxis signs: lip, face or tongue swelling, wheeze, trouble breathing, dizziness, low blood pressure
- Call for help; lay flat with legs raised; adrenaline per protocol; oxygen; monitor; BLS if needed; hospital
- Faint: lay flat and raise legs; low sugar: check glucose and treat per protocol
- Run a team response with a leader and a recorder; debrief', 'text', 'published', true, 3 from public.courses where slug='staff-nurse';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('65920abe-2015-4f11-b21b-e01fa861affc', 'Module 5 study notes (PDF)', 'pdf', '/resources/staff-nurse/staff-nurse-module-5-emergencies-and-reactions.pdf');
insert into public.course_modules (id, course_id, title, position) select '87b382d2-3ae6-4091-a848-567a8dda2073', id, 'N6 Patient counselling and aftercare', 6 from public.courses where slug='staff-nurse';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '5461c805-3aba-4d71-8474-cd580e745460', '87b382d2-3ae6-4091-a848-567a8dda2073', id, 'Counselling and teach-back', 'Counsel with clear words and teach-back.', 240, 'Key points:
- Plain words, short sentences, two or three points at a time, honest and warm
- Teach-back: ask the patient to say it back; re-explain if needed
- Aftercare: do, do not, expect; medicine instructions; warning signs; clinic number; review date
- Never promise results; record that aftercare was given', 'text', 'published', true, 1 from public.courses where slug='staff-nurse';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('5461c805-3aba-4d71-8474-cd580e745460', 'Module 6 study notes (PDF)', 'pdf', '/resources/staff-nurse/staff-nurse-module-6-patient-counselling-and-aftercare.pdf');
insert into public.course_modules (id, course_id, title, position) select 'ff2d4135-3ecb-47d9-94fa-348aa968ea56', id, 'Supervised practice, logbook and exams', 7 from public.courses where slug='staff-nurse';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '15ac9890-708b-4032-a21f-afd427f9d4c8', 'ff2d4135-3ecb-47d9-94fa-348aa968ea56', id, 'Supervised practice, logbook and exams', '8 hours supervised practice, then the knowledge test, two practical exams and the emergency drill.', 480, 'Assessment: knowledge test 50 MCQ in 75 minutes (pass 80%); practical exam 1 (instrument reprocessing and tray set-up); practical exam 2 (pre-procedure checklist, assisting a mock procedure, counselling); emergency drill (BLS on manikin and mock anaphylaxis, 100% of critical steps).
Logbook minimums before Level 1: instrument reprocessing cycles 20; procedures assisted 30; charts completed and checked 40; medication checks with a senior nurse 30; emergency drills 2.', 'text', 'published', true, 1 from public.courses where slug='staff-nurse';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('15ac9890-708b-4032-a21f-afd427f9d4c8', 'Module 7 study notes (PDF)', 'pdf', '/resources/staff-nurse/staff-nurse-module-7-supervised-practice-logbook-and-exams.pdf');
update public.lessons set body = transcript where course_id = (select id from public.courses where slug='staff-nurse');
-- Detailed curriculum and per-module study notes for: telecaller. No learner is enrolled yet, so lessons are rebuilt. Safe to re-run.
delete from public.course_modules where course_id = (select id from public.courses where slug='telecaller');
insert into public.course_modules (id, course_id, title, position) select '73307ce0-5263-4ac8-b846-9a6d423e3310', id, 'T1 Patient communication and voice', 1 from public.courses where slug='telecaller';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '0a419732-d18f-4219-bf09-c0ac6c93e135', '73307ce0-5263-4ac8-b846-9a6d423e3310', id, 'Voice', 'Use pace, tone and pauses to sound warm, clear and calm.', 160, 'Key points:
- Speak a little slower; slow down for names, numbers and dates
- Warm, steady tone with a smile; pause after questions
- Avoid fillers, slang and "yeah"; replace "I don''t know" with "let me find out"
- Quiet space, good headset, sit upright', 'text', 'published', true, 1 from public.courses where slug='telecaller';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('0a419732-d18f-4219-bf09-c0ac6c93e135', 'Module 1 study notes (PDF)', 'pdf', '/resources/telecaller/telecaller-module-1-patient-communication-and-voice.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '87152870-9f98-4ce0-b7c0-3b640c40095a', '73307ce0-5263-4ac8-b846-9a6d423e3310', id, 'Listening and language', null, 160, 'Key points:
- Let the patient finish; repeat back the concern; ask one question at a time
- Use simple words in English and the local language; no jargon
- Spell out and repeat back names, numbers and times
- Summarise before the next step', 'text', 'published', true, 2 from public.courses where slug='telecaller';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('87152870-9f98-4ce0-b7c0-3b640c40095a', 'Module 1 study notes (PDF)', 'pdf', '/resources/telecaller/telecaller-module-1-patient-communication-and-voice.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select 'b1dfecc6-81d0-42d0-b4f4-d2fe84863fb1', '73307ce0-5263-4ac8-b846-9a6d423e3310', id, 'Anxious, angry or confused patients', null, 160, 'Key points:
- Calm voice, listen, acknowledge and apologise, fix or escalate
- Anxious: slow and warm; angry: facts, no arguing; confused: small steps
- Pain, swelling, bleeding or reaction: transfer to nurse or doctor at once
- Never give medical advice', 'text', 'published', true, 3 from public.courses where slug='telecaller';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('b1dfecc6-81d0-42d0-b4f4-d2fe84863fb1', 'Module 1 study notes (PDF)', 'pdf', '/resources/telecaller/telecaller-module-1-patient-communication-and-voice.pdf');
insert into public.course_modules (id, course_id, title, position) select '29ea89fc-cf17-4027-a57c-c7566caebae7', id, 'T2 Treatment knowledge', 2 from public.courses where slug='telecaller';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select 'bfb55f24-6b88-45b2-99f1-0fda62e5736f', '29ea89fc-cf17-4027-a57c-c7566caebae7', id, 'Explaining common treatments', 'Explain common treatments in simple approved words.', 280, 'Key points:
- Explain each treatment in four parts: what, who, how, what next
- Use approved descriptions and sheets only
- Never say cure, painless, no side effects or permanent
- Sessions, time and downtime come from the approved sheet', 'text', 'published', true, 1 from public.courses where slug='telecaller';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('bfb55f24-6b88-45b2-99f1-0fda62e5736f', 'Module 2 study notes (PDF)', 'pdf', '/resources/telecaller/telecaller-module-2-treatment-knowledge.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select 'b31348b7-1d40-4098-a95f-2430af4871bc', '29ea89fc-cf17-4027-a57c-c7566caebae7', id, 'What to always add', null, 280, 'Key points:
- Always add: the doctor decides after examination, results vary, no guarantee
- Quote only the current approved prices, packages and offers
- If unsure, say you will confirm and call back
- Offer the consultation instead of promising', 'text', 'published', true, 2 from public.courses where slug='telecaller';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('b31348b7-1d40-4098-a95f-2430af4871bc', 'Module 2 study notes (PDF)', 'pdf', '/resources/telecaller/telecaller-module-2-treatment-knowledge.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select 'e62a3709-3fcf-43ac-948d-0c87c8af3aa9', '29ea89fc-cf17-4027-a57c-c7566caebae7', id, 'Questions to transfer', null, 280, 'Key points:
- Transfer: pregnancy, medicines, allergies, reactions, pain, swelling, bleeding, fever, current treatment, safety questions
- Explain why, give a short summary and stay on the line
- If nobody is available, take a message and promise a call-back you can keep
- Record every transfer', 'text', 'published', true, 3 from public.courses where slug='telecaller';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('e62a3709-3fcf-43ac-948d-0c87c8af3aa9', 'Module 2 study notes (PDF)', 'pdf', '/resources/telecaller/telecaller-module-2-treatment-knowledge.pdf');
insert into public.course_modules (id, course_id, title, position) select 'd7e0b70d-d48a-4113-ad74-abd74eb7bb2d', id, 'T3 Call flows and scripts', 3 from public.courses where slug='telecaller';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '855df991-e5f6-4d0c-a0ab-150137331af2', 'd7e0b70d-d48a-4113-ad74-abd74eb7bb2d', id, 'The six call flows', 'Follow the six VTIARA call flows.', 300, 'Key points:
- The six flows: new enquiry, booking, reminder, reschedule and cancellation, follow-up, complaint
- Booking: two options, confirm, read back, say what to bring
- Follow-up on day 2 or 3: pain, swelling or reaction goes to nurse or doctor at once
- Complaint: listen, apologise, log facts, branch manager the same hour', 'text', 'published', true, 1 from public.courses where slug='telecaller';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('855df991-e5f6-4d0c-a0ab-150137331af2', 'Module 3 study notes (PDF)', 'pdf', '/resources/telecaller/telecaller-module-3-call-flows-and-scripts.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select 'fd9c4b76-2fbe-4ced-8c8d-fa886ab649ff', 'd7e0b70d-d48a-4113-ad74-abd74eb7bb2d', id, 'Structure of every call', null, 300, 'Key points:
- Five parts: opening, discovery, summary, next step, closing
- Open questions then one at a time; note the patient''s own words
- Say the clinic name, your name and that the call is recorded
- Every call ends with a clear next step', 'text', 'published', true, 2 from public.courses where slug='telecaller';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('fd9c4b76-2fbe-4ced-8c8d-fa886ab649ff', 'Module 3 study notes (PDF)', 'pdf', '/resources/telecaller/telecaller-module-3-call-flows-and-scripts.pdf');
insert into public.course_modules (id, course_id, title, position) select 'f0fadf04-ee44-4231-a342-b1f374bb7bbf', id, 'T4 CRM use', 4 from public.courses where slug='telecaller';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '9e0d31a0-7d11-4469-a177-b425d019410f', 'f0fadf04-ee44-4231-a342-b1f374bb7bbf', id, 'Leads, fields and disposition codes', 'Create and update a lead with complete, accurate fields.', 180, 'Key points:
- Record name, number, source, concern in the patient''s words, treatment, branch, disposition, next follow-up and notes
- Dispositions: booked, call back, not interested, wrong number, transferred
- Every open lead has a follow-up date and time
- Notes are facts only', 'text', 'published', true, 1 from public.courses where slug='telecaller';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('9e0d31a0-7d11-4469-a177-b425d019410f', 'Module 4 study notes (PDF)', 'pdf', '/resources/telecaller/telecaller-module-4-crm-use.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '591b3043-7f86-44da-9531-4e981615d31a', 'f0fadf04-ee44-4231-a342-b1f374bb7bbf', id, 'Same-day updates and data privacy', null, 180, 'Key points:
- Enter the call during or straight after it; never later than the same day
- Search before creating to avoid duplicates
- Patient data only in the CRM; never in personal notes or chats
- Lock the screen; never share passwords', 'text', 'published', true, 2 from public.courses where slug='telecaller';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('591b3043-7f86-44da-9531-4e981615d31a', 'Module 4 study notes (PDF)', 'pdf', '/resources/telecaller/telecaller-module-4-crm-use.pdf');
insert into public.course_modules (id, course_id, title, position) select '2ea9464b-06fb-46da-bafb-7c4892efca9e', id, 'T5 Objection handling and ethical selling', 5 from public.courses where slug='telecaller';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '6f207d08-1c11-4217-8a79-772244e7bdd3', '2ea9464b-06fb-46da-bafb-7c4892efca9e', id, 'Listen, acknowledge, answer, offer', 'Use the pattern: listen, acknowledge, answer, offer.', 180, 'Key points:
- Pattern: listen, acknowledge, answer with facts, offer the next step
- Offer the consultation; never pressure
- No false urgency or exaggerated claims
- Respect a no and leave the door open', 'text', 'published', true, 1 from public.courses where slug='telecaller';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('6f207d08-1c11-4217-8a79-772244e7bdd3', 'Module 5 study notes (PDF)', 'pdf', '/resources/telecaller/telecaller-module-5-objection-handling-and-ethical-selling.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '93dc36e3-40e0-4022-a1f8-3a0c6f01594a', '2ea9464b-06fb-46da-bafb-7c4892efca9e', id, 'Common objections', null, 180, 'Key points:
- Price: acknowledge, explain what is included, mention approved packages
- Fear: the doctor explains and checks first
- Safe? Results? The doctor checks first; results vary
- Never criticise another clinic; never create false urgency', 'text', 'published', true, 2 from public.courses where slug='telecaller';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('93dc36e3-40e0-4022-a1f8-3a0c6f01594a', 'Module 5 study notes (PDF)', 'pdf', '/resources/telecaller/telecaller-module-5-objection-handling-and-ethical-selling.pdf');
insert into public.course_modules (id, course_id, title, position) select '740867b1-0d88-4cb7-bdeb-e39bb8f5da8b', id, 'T6 Compliance', 6 from public.courses where slug='telecaller';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '65277e85-c9d6-4cb7-9259-136d4740176f', '740867b1-0d88-4cb7-bdeb-e39bb8f5da8b', id, 'Who you may call', 'Call only people who enquired or consented and respect do-not-disturb.', 120, 'Key points:
- Call only people who enquired, booked or consented
- Honour a stop or do-not-disturb request at once and record it
- Follow telecom rules as confirmed by the legal advisor
- No outside or bought lists; if in doubt, do not call', 'text', 'published', true, 1 from public.courses where slug='telecaller';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('65277e85-c9d6-4cb7-9259-136d4740176f', 'Module 6 study notes (PDF)', 'pdf', '/resources/telecaller/telecaller-module-6-compliance.pdf');
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select 'd9839e70-d803-4d45-bcc4-ae2666228591', '740867b1-0d88-4cb7-bdeb-e39bb8f5da8b', id, 'Recording, privacy and claims', null, 120, 'Key points:
- Tell the patient the call may be recorded
- Never share patient details with anyone else
- No guarantees, cure claims, medical advice or false urgency
- Guarantee, medical advice or privacy breach is an automatic fail', 'text', 'published', true, 2 from public.courses where slug='telecaller';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('d9839e70-d803-4d45-bcc4-ae2666228591', 'Module 6 study notes (PDF)', 'pdf', '/resources/telecaller/telecaller-module-6-compliance.pdf');
insert into public.course_modules (id, course_id, title, position) select '935446b4-ff73-4710-9726-ac56bb07a7f6', id, 'T7 Scored mock calls', 7 from public.courses where slug='telecaller';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select 'ba8558d6-0758-49cf-b31d-b8aa6a06a781', '935446b4-ff73-4710-9726-ac56bb07a7f6', id, 'Mock calls with coach feedback', 'Make scored mock calls that follow the flows and compliance rules.', 480, 'Key points:
- The scoring sheet has 8 areas; compliance is 20 points and critical
- Make 20 scored mock calls across all six flows
- Coach feedback after every 5 calls
- Pass: average 85% with no critical error', 'text', 'published', true, 1 from public.courses where slug='telecaller';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('ba8558d6-0758-49cf-b31d-b8aa6a06a781', 'Module 7 study notes (PDF)', 'pdf', '/resources/telecaller/telecaller-module-7-scored-mock-calls.pdf');
insert into public.course_modules (id, course_id, title, position) select '0c1940a2-8ef7-4b00-8cec-8a1f77600672', id, 'Knowledge test, call exam and monitored live calls', 8 from public.courses where slug='telecaller';
insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '052834b7-04a3-4747-8521-f449df03eccb', '0c1940a2-8ef7-4b00-8cec-8a1f77600672', id, 'Knowledge test, call exam and monitored live calls', '2 hours knowledge test and call exam, followed by 3 days of monitored live calls with a buddy.', 120, 'Pass rule: 80% on the knowledge test; mock-call average 85% with no critical error; 3 days of live calls reviewed. Certificate: Telecaller Level 1, valid 12 months.
Rules of the role: never diagnose, advise on medicines or promise results; quote only approved prices, packages and offers; call only people who have enquired or given consent; tell the patient when a call is recorded; record every call outcome in the CRM the same day.', 'text', 'published', true, 1 from public.courses where slug='telecaller';
insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('052834b7-04a3-4747-8521-f449df03eccb', 'Module 8 study notes (PDF)', 'pdf', '/resources/telecaller/telecaller-module-8-knowledge-test-call-exam-and-monitored-live-call.pdf');
update public.lessons set body = transcript where course_id = (select id from public.courses where slug='telecaller');
