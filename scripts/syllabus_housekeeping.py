# Detailed syllabus for the Housekeeping Training course (4 modules, 12 lessons, 20 hours after the 16-hour Common Core).
# Draft for review by the clinic's Medical Advisor and Academy Head. Product names, strengths, contact times and branch
# details are NOT invented here: they are marked "Your trainer will confirm" and filled in per branch from the product label.
# Block types: ('p', text) ('h', text) ('ul', [..]) ('ol', [..]) ('dd', [dos], [donts]) ('box', label, text) ('tbl', [head], [rows])

CONFIRM = 'Your trainer will confirm'

MODULES = {}

# ---------------------------------------------------------------- MODULE 1
MODULES[1] = dict(
    intro="Housekeeping is a patient-safety job. A clean room is only safe if the right cloth, the right product and the right order are used every time. This module explains your role and its limits, why we clean before we disinfect, and how to handle chemicals safely.",
    objectives=[
        'Explain what housekeeping does at VTIARA and what you must never do.',
        'Choose the correct colour-coded cloth and mop for each area.',
        'Explain why cleaning comes before disinfecting.',
        'Read a product label and use chemicals safely, without ever mixing them.',
    ],
    lessons=[
        dict(
            obj=['Describe your role in keeping patients and staff safe.', 'List the things housekeeping must never do.', 'Name the daily records you keep.'],
            blocks=[
                ('h', 'Why your job matters'),
                ('p', 'Patients in a skin and hair clinic have open skin, fresh procedures or sensitive scalps. A dirty handle, a wet floor or a mixed-up cloth can carry germs from one person to the next. When your work is done properly, nobody notices it; when it is missed, a patient can get an infection.'),
                ('h', 'What housekeeping does'),
                ('ul', [
                    'Cleans and resets treatment rooms between patients.',
                    'Cleans the waiting area, reception, corridors, washrooms and pantry on the branch routine.',
                    'Mixes and uses approved disinfectants exactly as taught.',
                    'Sorts biomedical waste into the right bins and moves it to the waste room.',
                    'Handles clean and soiled linen safely.',
                    'Cleans small spills using the spill kit and calls the nurse for anything bigger.',
                ]),
                ('h', 'What housekeeping must never do'),
                ('dd', [
                    'Call the nurse when you see a needle, a blade or broken glass.',
                    'Wait outside a procedure room until the nurse says it is safe to enter.',
                    'Ask when you are not sure. Asking is never a mistake.',
                ], [
                    'Touch a used needle, blade or any sharp item.',
                    'Touch, switch off or move a laser or any other device or its cables.',
                    'Move or read patient files, papers or screens.',
                    'Enter a procedure room during a procedure unless a nurse or doctor is present and says you may.',
                ]),
                ('h', 'Records you keep'),
                ('tbl', ['Record', 'What you write', 'How often'], [
                    ['Cleaning log', 'Area cleaned, time, your initials', 'Every time you clean the area'],
                    ['Washroom log', 'Time cleaned and checked', 'At least 3 times a day'],
                    ['Waste register', 'Bags and containers moved to the waste room, date and branch', 'Every handover'],
                    ['Disinfectant label', 'Date and time the solution was made', 'Each fresh batch'],
                ]),
                ('p', f'{CONFIRM}: the exact forms your branch uses and where they are kept.'),
            ],
            activity='Role-card game: the trainer reads out 12 situations (for example, "a needle on the floor", "a spill in the corridor", "the laser is on"). In pairs, decide for each: "I do it", "I call the nurse" or "I stay away". Discuss any difference of opinion.',
            check=[
                ('You see a loose needle on the floor. What do you do?', 'Stay away, keep others away and call the nurse. Never touch it.'),
                ('May you enter a procedure room while a procedure is going on?', 'Only if a nurse or doctor is present and says you may.'),
                ('Name two records housekeeping keeps.', 'For example: the cleaning log, the washroom log, the waste register.'),
            ],
            terms=[('Procedure room', 'A room where the doctor or trained staff treat patients.'), ('Sharps', 'Needles and blades; always handled only by clinical staff.')],
        ),
        dict(
            obj=['Choose the correct colour-coded cloth and mop for each area.', 'Explain why you clean first and then disinfect.'],
            blocks=[
                ('h', 'Clean first, then disinfect'),
                ('p', 'Dirt, dust and body oils cover germs and block the disinfectant from reaching them. So the order is always the same: first clean with detergent and water to remove dirt, then disinfect to kill the germs that are left.'),
                ('tbl', ['Step', 'What it does', 'Tool'], [
                    ['1. Clean', 'Removes dirt, dust and oils', 'Detergent, water, cloth or mop'],
                    ['2. Rinse / wipe dry (if the label says so)', 'Removes leftover detergent', 'Clean water, clean cloth'],
                    ['3. Disinfect', 'Kills germs on the clean surface', 'Approved disinfectant, left for the full contact time'],
                ]),
                ('h', 'Colour code for cloths and mops'),
                ('tbl', ['Colour', 'Use for', 'Never use for'], [
                    ['Red', 'Toilets and washroom floors', 'Anything outside the washroom'],
                    ['Yellow', 'Washbasins and taps', 'Toilets, floors, treatment rooms'],
                    ['Blue', 'Treatment rooms and reception', 'Washrooms, pantry'],
                    ['Green', 'Pantry', 'Washrooms, treatment rooms'],
                ]),
                ('box', 'Why colours matter', 'A cloth used in a toilet carries germs that must never reach a treatment room or the pantry. The colour code stops that without you having to think. Never swap colours, even for a quick wipe.'),
                ('h', 'Looking after your tools'),
                ('ul', [
                    'Wash cloths and mop heads after use, dry them fully and store them by colour.',
                    'Replace a torn cloth or worn mop head; they do not clean properly.',
                    'Wear gloves while you clean and wash your hands when you finish.',
                ]),
            ],
            activity='Colour-sort: the trainer lays out cloths and mops in four colours and cards for 12 areas (toilet floor, tap, bed, reception desk, pantry counter and so on). Place each card with the correct colour. Then explain to a partner what could go wrong if the colours were swapped.',
            check=[
                ('Which colour is for toilets and washroom floors?', 'Red.'),
                ('Which colour is for treatment rooms and reception?', 'Blue.'),
                ('Why do we clean before we disinfect?', 'Dirt blocks the disinfectant, so germs under it survive.'),
                ('Which colour is for the pantry and which for washbasins and taps?', 'Green for the pantry; yellow for washbasins and taps.'),
            ],
            terms=[('Detergent', 'A cleaning liquid that removes dirt and oil.'), ('Disinfectant', 'A product that kills germs on a clean surface.')],
        ),
        dict(
            obj=['Read a product label before every use.', 'Wear the right protective equipment for each product.', 'Explain why chemicals are never mixed and never moved to unlabelled bottles.'],
            blocks=[
                ('h', 'The label comes first'),
                ('p', 'The label tells you what the product is for, how to dilute it, how long to leave it on, which protective equipment to wear and what to do if it splashes. Read it every time, even for a product you have used for years.'),
                ('ul', [
                    'Product name and what it is for.',
                    'Dilution: how much product to how much water.',
                    'Contact time: how long the surface must stay wet.',
                    'Protective equipment: gloves, apron, mask, eye protection.',
                    'First aid and warnings.',
                ]),
                ('h', 'Protective equipment (PPE)'),
                ('p', f'Wear gloves for all cleaning. Add an apron, a mask or eye protection where the label or your trainer says so. {CONFIRM} the PPE for each product used in your branch.'),
                ('h', 'Never mix chemicals'),
                ('box', 'Danger', 'Bleach (chlorine) mixed with acids or with ammonia-based products gives off toxic gas that can burn the eyes and lungs. Never mix two products, and never "top up" one product with another.'),
                ('h', 'Storage and labelling'),
                ('dd', [
                    'Keep every container in its original, labelled bottle.',
                    'Store chemicals in the locked or designated cupboard, away from food, and keep acids and bleach apart.',
                    'Wipe a spilled product at once and tell your supervisor.',
                ], [
                    'Pour chemicals into drink bottles or unlabelled bottles.',
                    'Mix products or use a product you cannot identify.',
                    'Smell a product to check what it is.',
                ]),
                ('h', 'If something goes wrong'),
                ('ul', [
                    'Splash on skin: rinse with plenty of running water and tell your supervisor.',
                    'Splash in the eyes: rinse with running water for several minutes and get medical help at once.',
                    'Strong fumes or coughing: leave the area, get fresh air and tell your supervisor.',
                ]),
                ('p', f'{CONFIRM}: the eye-wash point, first-aid box and the emergency contact in your branch.'),
            ],
            activity='Label reading: the trainer gives each group five real product labels. Find the dilution, the contact time and the PPE on each. Then match each product to the area where it is used and say what could go wrong if it were mixed with another.',
            check=[
                ('Where do you find the dilution and the contact time?', 'On the product label, confirmed with the branch policy.'),
                ('Which mix gives toxic gas?', 'Bleach with acids or with ammonia-based products.'),
                ('Can you pour a disinfectant into an empty drink bottle to carry it?', 'No. Every container must keep its original label.'),
                ('Product splashes into your eyes. What do you do?', 'Rinse with running water for several minutes, tell your supervisor and get medical help at once.'),
            ],
            terms=[('PPE', 'Personal protective equipment such as gloves, apron, mask and eye protection.'), ('Contact time', 'How long a disinfectant must stay wet on a surface to work.')],
        ),
    ],
    summary=['Housekeeping protects patients; never touch sharps, devices, files or enter a procedure room during a procedure.', 'Always clean first, then disinfect.', 'Colour code: red toilets and washroom floors, yellow basins and taps, blue treatment rooms and reception, green pantry.', 'Read the label every time; never mix chemicals; never use unlabelled bottles.'],
)

# ---------------------------------------------------------------- MODULE 2
MODULES[2] = dict(
    intro="This module is the heart of the job. You learn to make a disinfectant solution correctly, to clean a room in the right order, to turn a treatment room over between patients in about 10 minutes and to respond to a spill.",
    objectives=[
        'Dilute a disinfectant correctly and label it.',
        'Respect the contact time.',
        'Clean a room clean to dirty, top to bottom, far to near, with two buckets.',
        'Turn over a treatment room and clean a washroom to the branch routine.',
        'Respond to a blood or body-fluid spill using SOP-HK-04.',
    ],
    lessons=[
        dict(
            obj=['Calculate a simple dilution.', 'Make, label and discard a solution correctly.', 'Explain contact time.'],
            blocks=[
                ('h', 'Why dilution matters'),
                ('p', 'Too weak and the product does not kill germs. Too strong and it harms skin, damages surfaces and gives off fumes. The label is always the first source; the numbers below show how the method works.'),
                ('h', 'Typical strengths used in clinics'),
                ('tbl', ['Use', 'Typical chlorine strength', 'Also written as'], [
                    ['General surfaces', '0.1%', '1,000 ppm'],
                    ['Blood or body-fluid spills', '1%', '10,000 ppm'],
                ]),
                ('p', f'These are typical values. {CONFIRM} the exact products and strengths used in your branch, and follow the label and the branch policy.'),
                ('h', 'Worked example (example product only)'),
                ('p', 'Suppose the label says the product is 5% chlorine. To make 0.1% you need to dilute it 50 times: 20 ml of product plus water up to 1 litre. To make 1% you dilute it 5 times: 200 ml of product plus water up to 1 litre. Always add the product to the water, never the other way, and use a measuring cup, not a guess.'),
                ('tbl', ['Wanted strength', 'Product', 'Add water to make', 'Check'], [
                    ['0.1% from a 5% product', '20 ml', '1 litre', '5 ÷ 0.1 = 50 times diluted'],
                    ['1% from a 5% product', '200 ml', '1 litre', '5 ÷ 1 = 5 times diluted'],
                ]),
                ('h', 'Making and labelling the solution'),
                ('ol', [
                    'Read the label and put on gloves and any other PPE it names.',
                    'Fill a clean, labelled bucket or bottle with the water first.',
                    'Measure the product with a measuring cup and add it to the water.',
                    'Stir gently; do not splash.',
                    'Write the product, strength, date and time on the label.',
                ]),
                ('h', 'Contact time'),
                ('p', 'After you apply a disinfectant, the surface must stay wet for the full contact time on the label. Wiping it dry too early stops it from working. If the surface dries before the time is up, apply it again.'),
                ('box', 'Fresh every day', 'Make a fresh solution every day. Throw away what is left at the end of the day and wash the bucket. Old solution loses strength.'),
            ],
            activity='Dilution practice with measuring cups and water: each learner makes 1 litre of "0.1%" and 1 litre of "1%" from a practice 5% product using the table above, labels both correctly and explains the contact time to the trainer.',
            check=[
                ('How often is fresh disinfectant solution made?', 'Every day, labelled with the date and time.'),
                ('What are the typical strengths for general surfaces and for blood or body-fluid spills?', '0.1% (1,000 ppm) for general surfaces; 1% (10,000 ppm) for spills. Confirm with the branch policy.'),
                ('What is contact time?', 'How long the surface must stay wet with disinfectant for it to work.'),
                ('Do you add water to the product or product to the water?', 'Add the product to the water.'),
            ],
            terms=[('Dilution', 'Mixing a strong product with water to the correct strength.'), ('ppm', 'Parts per million; 1,000 ppm equals 0.1%.')],
        ),
        dict(
            obj=['Clean in the right order and direction.', 'Name the high-touch surfaces and clean them first.', 'Use two-bucket mopping.'],
            blocks=[
                ('h', 'The golden rules of cleaning order'),
                ('ul', [
                    'Clean to dirty: start with the least dirty area and finish with the dirtiest.',
                    'Top to bottom: dust and drips fall, so do the high surfaces before the floor.',
                    'Far to near: start at the far end and work back towards the door so you never walk on a clean floor.',
                ]),
                ('h', 'High-touch surfaces'),
                ('p', 'These are the surfaces many hands touch. They carry the most germs, so clean and disinfect them first and most often.'),
                ('tbl', ['Area', 'High-touch surfaces'], [
                    ['Treatment room', 'Door handle, light switches, bed rails and bed cover, trolley handles, chair arms, taps, tray tops'],
                    ['Reception and waiting area', 'Desk, pen, card machine, door handles, chair arms, lift buttons'],
                    ['Washroom', 'Door handle, flush, taps, soap dispenser, light switch'],
                ]),
                ('h', 'Two-bucket mopping'),
                ('ol', [
                    'Bucket 1 holds the cleaning or disinfectant solution. Bucket 2 holds clean rinse water.',
                    'Dip the mop in bucket 1, wring it and mop a small section.',
                    'Rinse the mop in bucket 2 and wring it out, then dip it in bucket 1 again.',
                    'Change the water in bucket 2 when it looks dirty and change both at the end of each area.',
                    'Place a wet floor sign before you start and keep it until the floor is dry.',
                ]),
                ('dd', [
                    'Work from the cleanest area to the dirtiest.',
                    'Put up the wet floor sign first.',
                    'Wash your hands when you change area.',
                ], [
                    'Mop back and forth over the same dirty water.',
                    'Carry a cloth from the washroom to a treatment room.',
                    'Leave a wet floor without a sign.',
                ]),
            ],
            activity='Walk the route: in the mock treatment room, mark the high-touch surfaces with sticky notes, then plan the cleaning order on paper (top to bottom, far to near, clean to dirty). Compare plans, then clean the room using two buckets while the trainer observes.',
            check=[
                ('In which direction do you clean?', 'Clean to dirty, top to bottom, far to near.'),
                ('Name four high-touch surfaces in a treatment room.', 'For example: door handle, light switch, bed rails, trolley handle, chair arm, tap.'),
                ('Why do we use two buckets?', 'So the dirty mop water does not spread dirt over the clean floor.'),
            ],
            terms=[('High-touch surface', 'A surface that many hands touch, such as a door handle.'), ('Two-bucket method', 'One bucket for solution, one for rinse water.')],
        ),
        dict(
            obj=['Turn over a treatment room between patients in about 10 minutes.', 'Follow the end-of-day and washroom routines.', 'Keep the cleaning log correctly.'],
            blocks=[
                ('h', 'Treatment room turnover (SOP-HK-01)'),
                ('p', f'A room is turned over after every patient. The target is about 10 minutes. {CONFIRM} the full branch SOP; the steps below are the standard sequence.'),
                ('ol', [
                    'Wash your hands and put on gloves and any PPE the branch requires.',
                    'Remove waste into the correct bags without pressing them down. Do not touch sharps; if any are out, call the nurse.',
                    'Remove used linen into the soiled linen bag, without shaking it.',
                    'Clean and disinfect high-touch surfaces: bed rails, trolley, chair arms, handles, switches, taps.',
                    'Wipe the bed or couch, then the rest of the surfaces top to bottom.',
                    'Mop the floor far to near with the blue mop, using two buckets.',
                    'Respect the contact time; do not let the nurse reuse the room until the surfaces are ready.',
                    'Put fresh linen on, restock only what the nurse asks for, remove PPE, wash your hands and fill in the log.',
                ]),
                ('h', 'End-of-day deep clean'),
                ('ul', [
                    'Empty and wash all buckets; make fresh solution for the next day.',
                    'Clean and disinfect all surfaces and floors in every room in the branch order.',
                    'Wash cloths and mop heads and dry them.',
                    'Move waste to the waste room and update the register.',
                    'Lock the chemical cupboard and sign the log.',
                ]),
                ('h', 'Washroom routine (SOP-HK-03)'),
                ('ul', [
                    'Clean at least 3 times a day, using red-code tools only, and sign the washroom log each time.',
                    'Order: handles and switches, basin and taps (yellow), toilet seat and bowl, then the floor (red) last.',
                    'Refill soap, paper and sanitiser, and put up a wet floor sign.',
                    'Wash your hands thoroughly when you finish.',
                ]),
            ],
            activity='Timed turnover: each learner turns over the mock treatment room against the clock with a buddy checking the steps. The target is about 10 minutes, but do not rush the contact time. Debrief: what slowed you down, what did you miss?',
            check=[
                ('What is the target time for a treatment room turnover?', 'About 10 minutes.'),
                ('How many times a day are washrooms cleaned at least, and with which colour tools?', 'At least 3 times a day, with red-code tools, and logged.'),
                ('Which is cleaned last in a washroom?', 'The floor.'),
                ('When do you put new linen on the bed?', 'After the surfaces are cleaned and disinfected.'),
            ],
            terms=[('Turnover', 'Cleaning and resetting a room for the next patient.'), ('SOP', 'Standard operating procedure: the steps the clinic has agreed to follow.')],
        ),
        dict(
            obj=['Recognise which spills you may clean and which need the nurse.', 'Follow SOP-HK-04 for a small blood or body-fluid spill.', 'Protect yourself and others during a spill.'],
            blocks=[
                ('h', 'First, decide who cleans'),
                ('p', 'Housekeeping may clean a small spill using the spill kit. A large spill, a spill with broken glass or sharps, or any spill during a procedure is handled by the nurse; you keep others away and wait.'),
                ('h', 'Spill response (SOP-HK-04)'),
                ('ol', [
                    'Keep people away and tell the nurse. Put up a sign or barrier.',
                    'Wash your hands and put on gloves, an apron and any other PPE in the spill kit.',
                    'Cover the spill with absorbent paper or the absorbent in the kit.',
                    'Pour or apply the 1% chlorine solution over it and leave it for the contact time on the label.',
                    'Pick up the paper with a scoop or card, without touching it with your hands, and put it into the yellow bag.',
                    'Clean the area with detergent and water, then disinfect it with the 0.1% solution.',
                    'Put all used items and your gloves into the yellow bag; close it and place it in the waste room.',
                    'Wash your hands, restock the spill kit, record the spill and tell the nurse it is done.',
                ]),
                ('p', f'{CONFIRM}: the contact time on the branch product, where the spill kit is kept and how the spill is recorded.'),
                ('box', 'If you are exposed', 'If blood or body fluid touches broken skin or your eyes, rinse well with running water and tell your supervisor and the nurse straight away. Do not wait until the end of the shift.'),
                ('dd', [
                    'Keep others away and call the nurse first.',
                    'Wear gloves and an apron before you touch anything.',
                    'Record the spill and restock the kit.',
                ], [
                    'Wipe a spill with a dry cloth or mop; it spreads germs.',
                    'Pick up broken glass or a sharp with your hands.',
                    'Use a normal cloth or mop that you will use again.',
                ]),
            ],
            activity='Spill drill with coloured water: in groups of three (cleaner, observer, nurse), the trainer makes a small "spill". The cleaner follows the 8 steps out loud while the observer ticks them off on the checklist and the nurse answers questions. Rotate the roles.',
            check=[
                ('What is the first step in a blood or body-fluid spill?', 'Keep people away and tell the nurse.'),
                ('What strength is typical for a blood or body-fluid spill?', '1% chlorine solution (10,000 ppm); confirm with branch policy.'),
                ('A spill has broken glass in it. What do you do?', 'Do not touch it; keep people away and call the nurse.'),
                ('Where do the used paper and gloves go?', 'Into the yellow bag, then to the waste room.'),
            ],
            terms=[('Spill kit', 'A box with absorbent, gloves, apron, scoop and bags for cleaning spills.'), ('Exposure', 'Blood or body fluid reaching broken skin, eyes or mouth.')],
        ),
    ],
    summary=['Dilute from the label: typical 0.1% for surfaces and 1% for spills; add product to water; label with date and time; fresh daily.', 'Clean to dirty, top to bottom, far to near, with two buckets.', 'High-touch surfaces first.', 'Treatment room turnover takes about 10 minutes; washrooms at least 3 times a day with red tools.', 'Spill: keep people away, tell the nurse, cover, disinfect, bag, wash hands, record.'],
)

# ---------------------------------------------------------------- MODULE 3
MODULES[3] = dict(
    intro="Waste, linen and special rooms are where housekeeping errors do the most harm. This module teaches the colour-coded bins, how to handle and store waste, how to deal with linen, and the rules for procedure rooms and laser rooms.",
    objectives=[
        'Sort waste into the correct colour-coded bin.',
        'Handle, store and hand over waste safely.',
        'Handle clean and soiled linen without spreading germs.',
        'Follow the safety rules for procedure rooms and laser rooms.',
    ],
    lessons=[
        dict(
            obj=['Name what goes in each colour of bin or container.', 'Tell the nurse when you are unsure instead of guessing.'],
            blocks=[
                ('h', 'Why waste is sorted'),
                ('p', 'Waste from a clinic can carry infection or injure the person who handles it. Sorting it at the point where it is made keeps staff safe and lets the waste vendor treat each type correctly. The rules come from the Biomedical Waste Management Rules, 2016.'),
                ('tbl', ['Container', 'What goes in', 'Who fills it'], [
                    ['Yellow bag', 'Soiled dressings, cotton, gauze, contaminated items, expired medicines', 'Nurse and housekeeping'],
                    ['Red bag', 'Contaminated plastics such as tubing, syringes without needles and gloves', 'Nurse and housekeeping'],
                    ['White translucent puncture-proof container', 'Needles and blades', 'Nurse or doctor only; housekeeping never handles these'],
                    ['Blue box', 'Glass vials and ampoules', 'Nurse or doctor only'],
                    ['Black bag', 'General waste such as paper and packaging', 'Everyone'],
                ]),
                ('p', f'{CONFIRM}: the current Biomedical Waste Management Rules and your waste vendor\'s instructions, and which bins are in each room of your branch.'),
                ('box', 'When in doubt', 'If you do not know which bin an item belongs in, do not guess. Leave it where it is and ask the nurse. A wrong bin can injure the next person or break the law.'),
                ('dd', [
                    'Sort waste at the point where it is made.',
                    'Check the colour of the bin before you put anything in.',
                    'Ask the nurse about anything you cannot identify.',
                ], [
                    'Put general waste in a yellow or red bag; it only makes more infectious waste.',
                    'Touch the white container, a needle or a blade.',
                    'Take anything out of a bin once it is in.',
                ]),
            ],
            activity='Sorting game: the trainer puts 30 clean practice items (gauze, plastic tubing, gloves, glass vial, paper, packaging) on the table with the five bins. Sort them against the clock, then check as a group. Explain the three most common mistakes.',
            check=[
                ('Which bag takes soiled cotton, gauze and dressings?', 'Yellow.'),
                ('Which container takes needles and blades, and who handles it?', 'White translucent puncture-proof container; only clinical staff.'),
                ('Which bin takes glass vials and ampoules?', 'Blue box.'),
                ('You are not sure which bin an item goes in. What do you do?', 'Ask the nurse; do not guess.'),
            ],
            terms=[('Biomedical waste', 'Waste from patient care that may carry infection or cause injury.'), ('Segregation', 'Sorting waste into the correct bin at the source.')],
        ),
        dict(
            obj=['Fill, close and move waste safely.', 'Keep the waste register.', 'Store waste in the waste room and hand it over correctly.'],
            blocks=[
                ('h', 'Handling bags'),
                ('ul', [
                    'Fill a bag only up to three-quarters, then close it with a tie.',
                    'Never press down on a bag and never put your hands inside.',
                    'Carry a bag by the neck, away from your body; never drag it.',
                    'Never mix categories. Never pour liquids into a bag.',
                    'Label each bag with the date and the branch.',
                ]),
                ('h', 'Storage and handover'),
                ('ol', [
                    'Take sealed, labelled bags to the locked waste room on the branch route.',
                    'Store them by colour; keep the room locked.',
                    'Write what you moved in the waste register with the date and your initials.',
                    'Hand waste over only to the authorised waste vendor, in the presence of the supervisor, and record it.',
                ]),
                ('dd', [
                    'Wear gloves when you handle bags and wash your hands afterwards.',
                    'Replace the bag liner and re-label before the next use.',
                    'Tell your supervisor if a bag is torn or leaking.',
                ], [
                    'Keep waste in a corridor or public area.',
                    'Give waste to anyone who is not the authorised vendor.',
                    'Reuse a bag or empty it into another.',
                ]),
                ('box', 'If a bag leaks', 'Keep people away, tell the nurse and use the spill steps (SOP-HK-04). Put the torn bag into a new bag of the same colour.'),
                ('p', f'{CONFIRM}: the waste room location, who holds the key, the vendor pick-up days and the register format.'),
            ],
            activity='Walk the route: the trainer takes the group on the real waste route, from the treatment room to the waste room. Read the register together and practise filling in one entry. Then each learner explains the route and the rules back to the group.',
            check=[
                ('How full may a waste bag be?', 'Up to three-quarters.'),
                ('Why do you never press down on a bag?', 'There may be a needle or glass inside; pressing can cause an injury.'),
                ('Who may you hand waste to?', 'Only the authorised waste vendor, recorded in the register.'),
                ('What do you write on each bag?', 'The date and the branch.'),
            ],
            terms=[('Waste register', 'The book that records waste moved and handed over.'), ('Authorised vendor', 'The licensed company that collects and treats biomedical waste.')],
        ),
        dict(
            obj=['Handle clean and soiled linen safely.', 'Keep clean and soiled linen apart.'],
            blocks=[
                ('h', 'Why linen needs care'),
                ('p', 'Bed covers, towels and gowns can carry skin cells, fluids and germs. Shaking linen throws those germs into the air and onto you. Soiled linen is handled as if it were infectious.'),
                ('h', 'Steps for soiled linen'),
                ('ol', [
                    'Wear gloves and any PPE required.',
                    'Roll the linen with the soiled side inward; do not shake it or hold it against your body.',
                    'Put it straight into the soiled linen bag at the point of use. Do not put it on the floor.',
                    'Close the bag, carry it away from your body and send it to the laundry on the branch route.',
                    'Remove your gloves and wash your hands.',
                ]),
                ('h', 'Clean linen'),
                ('ul', [
                    'Store clean linen on closed shelves, off the floor, away from the soiled linen and the waste.',
                    'Carry clean linen in a covered trolley or bag.',
                    'Put clean linen on only after the surfaces have been cleaned and disinfected.',
                    'If clean linen is dropped, treat it as soiled.',
                ]),
                ('p', f'{CONFIRM}: where the linen bags and the laundry pick-up point are in your branch.'),
            ],
            activity='Linen practice: each learner removes a practice sheet, rolls it correctly, bags it and then makes the bed with clean linen. The trainer checks that nothing was shaken and that the soiled and clean paths never cross.',
            check=[
                ('Do you shake soiled linen to remove the dirt?', 'No. Shaking spreads germs into the air.'),
                ('Where does soiled linen go?', 'Straight into the soiled linen bag at the point of use, never on the floor.'),
                ('You drop a clean towel on the floor. What do you do?', 'Treat it as soiled and put it in the soiled linen bag.'),
            ],
            terms=[('Soiled linen', 'Used linen that may have fluids or germs on it.'), ('Point of use', 'The place where the linen is used.')],
        ),
        dict(
            obj=['Follow the rules for entering and cleaning procedure rooms.', 'Follow the safety rules for the laser room.', 'Respond correctly to a loose sharp or a damaged device.'],
            blocks=[
                ('h', 'Procedure rooms'),
                ('p', 'Procedure rooms are where the doctor and nurses treat patients. They are cleaned between patients, and only when no procedure is going on.'),
                ('ul', [
                    'Do not enter during a procedure unless a nurse or doctor is present and says you may.',
                    'Clean only what you are asked to clean; do not move trays, instruments or equipment.',
                    'Never touch used sharps, instruments or patient items. Tell the nurse if any are out.',
                    'Keep the patient\'s privacy: do not read or move files, screens or documents.',
                ]),
                ('h', 'The laser room'),
                ('box', 'Laser room rule', 'Enter only when the nurse tells you the device is off. Never touch a device, switch it on or off, move it, or move its cables. Wear protective eyewear if the room requires it.'),
                ('ul', [
                    'Check the door sign: if the "laser in use" light or sign is on, do not enter.',
                    'Wipe the outside of the device only if the nurse tells you to and shows you how.',
                    'Clean the floor and the other surfaces away from the cables.',
                    'If a cable is loose, a device is damaged or you smell burning, leave and tell the nurse straight away.',
                ]),
                ('h', 'Needles, blades and glass'),
                ('dd', [
                    'Stay away from a loose needle, blade or broken glass and keep others away.',
                    'Call the nurse straight away.',
                    'Tell the nurse if you think you have been pricked or cut, and see the doctor at once.',
                ], [
                    'Pick up a sharp, even with a cloth or gloves.',
                    'Push a sharp aside with your foot or a mop.',
                    'Put a sharp in any bin.',
                ]),
                ('p', f'{CONFIRM}: the laser room signs, the protective eyewear rule and the nurse to call in each branch.'),
            ],
            activity='Scenario cards in groups: "The laser room door is open", "A needle is under the bed", "A cable is loose", "The nurse asks you to wipe the device". For each, say what you do, what you do not do and whom you call. Share one scenario with the class.',
            check=[
                ('When may housekeeping enter the laser room?', 'Only when the nurse says the device is off.'),
                ('May you move a laser or its cables to clean under it?', 'No. Never touch a device or move cables.'),
                ('You see a needle on the floor in a procedure room. What do you do?', 'Stay away, keep others away and call the nurse.'),
                ('You think you have been pricked by a needle. What do you do?', 'Tell the nurse and see the doctor at once; do not wait.'),
            ],
            terms=[('Laser', 'A medical device that uses a strong beam of light; only trained staff use it.'), ('Sharp', 'Any needle, blade or broken glass that can cut or prick.')],
        ),
    ],
    summary=['Waste colours: yellow soiled dressings and contaminated items; red contaminated plastics; white puncture-proof container for needles and blades (clinical staff only); blue box for glass vials; black bag for general waste.', 'Fill bags only three-quarters, never press down, never mix, label with date and branch, hand over only to the authorised vendor.', 'Linen: gloves on, do not shake, bag at the point of use, keep soiled and clean apart.', 'Procedure rooms and laser rooms: enter only when the nurse says so; never touch devices or sharps.'],
)

# ---------------------------------------------------------------- MODULE 4
REVISION_BANK = [
    ('Module 1', 'Which colour cloth and mop is for toilets and washroom floors?', 'Red.'),
    ('Module 1', 'Which colour is for treatment rooms and reception?', 'Blue.'),
    ('Module 1', 'What is the correct order of cleaning?', 'Clean first, then disinfect.'),
    ('Module 1', 'Name a dangerous chemical mix.', 'Bleach with acids or with ammonia-based products; it gives toxic gas.'),
    ('Module 2', 'How often is fresh disinfectant made?', 'Every day, labelled with date and time.'),
    ('Module 2', 'Typical strengths for general surfaces and for spills?', '0.1% (1,000 ppm) and 1% (10,000 ppm); confirm with branch policy.'),
    ('Module 2', 'In which direction do you clean a room?', 'Clean to dirty, top to bottom, far to near.'),
    ('Module 2', 'First step in a blood or body-fluid spill?', 'Keep people away and tell the nurse.'),
    ('Module 2', 'How often are washrooms cleaned at least?', 'Three times a day, with red-code tools, and logged.'),
    ('Module 3', 'Which bag takes soiled dressings, cotton and gauze?', 'Yellow.'),
    ('Module 3', 'Which container takes needles and blades?', 'White translucent puncture-proof container; clinical staff only.'),
    ('Module 3', 'How full may a waste bag be?', 'Up to three-quarters.'),
    ('Module 3', 'When may you enter the laser room?', 'Only when the nurse says the device is off.'),
    ('Module 3', 'What do you do with a loose needle?', 'Stay away and call the nurse.'),
]
