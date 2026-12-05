-- Idempotent reference data applied on every API boot (ON CONFLICT DO NOTHING).
-- Copy comes from the KaaamNow Figma file; marketplace values are OWNER DECISIONS.

-- Figma SH · Language
INSERT INTO languages (code, english_name, native_name, sort_order) VALUES
    ('en', 'English',   'English',   1),
    ('hi', 'Hindi',     'हिन्दी',      2),
    ('ta', 'Tamil',     'தமிழ்',      3),
    ('te', 'Telugu',    'తెలుగు',     4),
    ('kn', 'Kannada',   'ಕನ್ನಡ',      5),
    ('ml', 'Malayalam', 'മലയാളം',    6),
    ('mr', 'Marathi',   'मराठी',      7),
    ('bn', 'Bengali',   'বাংলা',      8),
    ('gu', 'Gujarati',  'ગુજરાતી',    9),
    ('pa', 'Punjabi',   'ਪੰਜਾਬੀ',     10),
    ('or', 'Odia',      'ଓଡ଼ିଆ',      11),
    ('ur', 'Urdu',      'اردو',      12)
ON CONFLICT (code) DO NOTHING;

-- Figma "Work type" / "Business type" chips, plus unorganised-sector daily work.
INSERT INTO work_categories (slug, name, icon, sort_order) VALUES
    ('hospitality',      'Hospitality',              'coffee',        1),
    ('retail',           'Retail',                   'shopping-bag',  2),
    ('events',           'Events',                   'calendar',      3),
    ('delivery',         'Delivery',                 'truck',         4),
    ('house-help',       'House Help / Maid',        'home',          5),
    ('cooking',          'Cook',                     'chef-hat',      6),
    ('cleaning',         'Cleaning',                 'sparkles',      7),
    ('babysitting',      'Babysitting / Nanny',      'baby',          8),
    ('elder-care',       'Elder Care',               'heart-handshake', 9),
    ('driver',           'Driver',                   'car',           10),
    ('security',         'Security Guard',           'shield',        11),
    ('construction',     'Construction Labour',      'hard-hat',      12),
    ('loading',          'Loading / Unloading',      'package',       13),
    ('warehouse',        'Warehouse Helper',         'warehouse',     14),
    ('gardening',        'Gardening',                'leaf',          15),
    ('painting',         'Painter',                  'paintbrush',    16),
    ('plumbing',         'Plumber',                  'wrench',        17),
    ('electrician',      'Electrician',              'zap',           18),
    ('carpentry',        'Carpenter',                'hammer',        19),
    ('tailoring',        'Tailoring',                'scissors',      20),
    ('laundry',          'Laundry / Ironing',        'shirt',         21),
    ('kitchen-helper',   'Kitchen Helper',           'utensils',      22),
    ('waiter',           'Waiter / Server',          'concierge-bell', 23),
    ('shop-helper',      'Shop Helper',              'store',         24),
    ('office-boy',       'Office Assistant / Peon',  'briefcase',     25),
    ('car-wash',         'Car Wash',                 'droplets',      26),
    ('pet-care',         'Pet Care',                 'paw-print',     27),
    ('cook',             'Cook (Hotel / Restaurant)', 'chef-hat',     28),
    ('hotel-staff',      'Hotel Staff',              'bed',           29),
    ('ac-technician',           'AC Technician / Repair',          'air-vent',        30),
    ('appliance-repair',        'Appliance Repair Technician',     'plug',            31),
    ('ro-technician',           'RO / Water Purifier Technician',  'droplet',         32),
    ('pest-control',            'Pest Control Worker',             'bug',             33),
    ('deep-cleaning',           'Deep Cleaning',                   'spray-can',       34),
    ('chef',                    'Chef / Head Cook',                'chef-hat',        35),
    ('dishwasher',              'Dishwasher / Kitchen Steward',    'utensils-crossed', 36),
    ('catering-staff',          'Catering Staff',                  'utensils',        37),
    ('barista',                 'Barista',                         'coffee',          38),
    ('cashier',                 'Cashier / Billing Staff',         'receipt',         39),
    ('sales-executive',         'Sales Executive',                 'trending-up',     40),
    ('storekeeper',             'Storekeeper',                     'boxes',           41),
    ('inventory-assistant',     'Inventory Assistant',             'clipboard-list',  42),
    ('receptionist',            'Receptionist / Front Desk',       'bell',            43),
    ('data-entry',              'Data Entry Operator',             'keyboard',        44),
    ('computer-operator',       'Computer Operator',               'monitor',         45),
    ('customer-support',        'Customer Support Executive',      'headphones',      46),
    ('bike-delivery',           'Bike Delivery Partner',           'bike',            47),
    ('courier',                 'Courier / Parcel Delivery',       'package',         48),
    ('picker-packer',           'Picker / Packer',                 'package-check',   49),
    ('forklift-operator',       'Forklift Operator',               'forklift',        50),
    ('factory-helper',          'Factory Helper',                  'factory',         51),
    ('machine-operator',        'Machine Operator',                'cog',             52),
    ('production-line',         'Production Line Worker',          'settings',        53),
    ('packaging',               'Packaging Worker',                'package-open',    54),
    ('quality-checker',         'Quality Checker',                 'badge-check',     55),
    ('mason',                   'Mason / Raj Mistri',              'brick-wall',      56),
    ('tile-fitter',             'Tile / Marble Fitter',            'grid-3x3',        57),
    ('welder',                  'Welder',                          'flame',           58),
    ('fabricator',              'Fabricator',                      'wrench',          59),
    ('false-ceiling',           'False Ceiling Worker',            'layers',          60),
    ('glass-fitter',            'Glass / Aluminium Fitter',        'square',          61),
    ('construction-supervisor', 'Construction Supervisor',         'hard-hat',        62),
    ('event-setup',             'Event Setup Crew',                'tent',            63),
    ('sound-light',             'Sound / Light Technician',        'speaker',         64),
    ('photographer',            'Photographer / Videographer',     'camera',          65),
    ('housekeeping',            'Housekeeping Staff',              'bed-double',      66),
    ('facility-maintenance',    'Facility Maintenance Technician', 'hammer',          67),
    ('beautician',              'Beautician / Salon Staff',        'sparkle',         68),
    ('barber',                  'Hairdresser / Barber',            'scissors',        69),
    ('makeup-artist',           'Makeup Artist',                   'brush',           70),
    ('mobile-repair',           'Mobile Repair Technician',        'smartphone',      71),
    ('it-technician',           'Computer / IT Technician',        'laptop',          72),
    ('tutor',                   'Tutor / Home Tutor',              'book-open',       73),
    ('waste-collection',        'Waste Collection Worker',         'trash-2',         74),
    ('bartender',               'Bartender',                       'wine',            75),
    ('bike-driver',             'Bike Driver',                     'bike',            76),
    ('sweeper',                 'Sweeper',                         'brush',           77),
    ('parking-attendant',       'Parking Attendant',               'square-parking',  78),
    ('lift-operator',           'Lift Operator',                   'arrow-up-down',   79),
    ('room-service',            'Room Service',                    'concierge-bell',  80),
    ('floor-cleaner',           'Floor Cleaner',                   'sparkles',        81),
    ('banquet-helper',          'Banquet Helper',                  'utensils',        82),
    ('counter-staff',           'Counter Staff',                   'store',           83),
    ('helper',                  'Helper',                          'hand-helping',    84),
    ('other',            'Other',                    'more-horizontal', 99)
ON CONFLICT (slug) DO NOTHING;

-- Business / Work type chips: one list for households and commercial hirers alike.
INSERT INTO business_types (slug, name, icon, sort_order) VALUES
    ('household',             'Household',                         'home',            1),
    ('personal-residence',    'Personal Residence',                'house',           2),
    ('apartment',             'Apartment / Flat',                  'building-2',      3),
    ('independent-house',     'Independent House / Villa',         'house-plus',      4),
    ('rental-property',       'Rental Property',                   'key-round',       5),
    ('residential-society',   'Residential Society',               'building',        6),
    ('office',                'Office',                            'briefcase',       7),
    ('corporate-office',      'Corporate Office',                  'landmark',        8),
    ('hospitality',           'Hospitality',                       'coffee',          9),
    ('retail',                'Retail',                            'shopping-bag',    10),
    ('events',                'Events',                            'calendar',        11),
    ('delivery',              'Delivery',                          'truck',           12),
    ('restaurant',            'Restaurant / Cafe',                 'utensils',        13),
    ('hotel',                 'Hotel / Guest House',               'bed',             14),
    ('catering',              'Catering',                          'chef-hat',        15),
    ('grocery',               'Grocery / Kirana Store',            'shopping-cart',   16),
    ('supermarket',           'Supermarket / Mall',                'store',           17),
    ('warehouse',             'Warehouse / Logistics',             'warehouse',       18),
    ('manufacturing',         'Factory / Manufacturing',           'factory',         19),
    ('construction',          'Construction',                      'hard-hat',        20),
    ('real-estate',           'Real Estate / Property Management', 'building',        21),
    ('healthcare',            'Hospital / Clinic',                 'stethoscope',     22),
    ('education',             'School / Coaching',                 'graduation-cap',  23),
    ('college',               'College / University',              'school',          24),
    ('salon',                 'Salon / Spa',                       'scissors',        25),
    ('gym',                   'Gym / Fitness Center',              'dumbbell',        26),
    ('cleaning',              'Cleaning / Facility Management',    'sparkles',        27),
    ('security',              'Security Services',                 'shield',          28),
    ('automobile',            'Automobile / Garage',               'car',             29),
    ('car-wash',              'Car Wash',                          'droplets',        30),
    ('laundry',               'Laundry / Dry Cleaning',            'shirt',           31),
    ('bakery',                'Bakery / Sweet Shop',               'cake',            32),
    ('pharmacy',              'Pharmacy',                          'pill',            33),
    ('ecommerce',             'E-commerce',                        'package',         34),
    ('agriculture',           'Farm / Agriculture',                'leaf',            35),
    ('wedding',               'Wedding / Banquet Hall',            'party-popper',    36),
    ('travel',                'Travel / Tourism',                  'plane',           37),
    ('call-center',           'Call Center / BPO',                 'headset',         38),
    ('it-software',           'IT / Software Company',             'laptop',          39),
    ('professional-services', 'Professional Services',             'briefcase-business', 40),
    ('ngo',                   'NGO / Non-profit',                  'hand-heart',      41),
    ('small-business',        'Shop / Small Business',             'store',           42),
    ('other',                 'Other',                             'more-horizontal', 99)
ON CONFLICT (slug) DO NOTHING;

INSERT INTO shift_filter_options
    (filter_type, slug, label, min_value, max_value, sort_order)
VALUES
    ('distance', 'within-1-km', 'Within 1 km', NULL, 1, 1),
    ('distance', 'within-3-km', 'Within 3 km', NULL, 3, 2),
    ('distance', 'within-5-km', 'Within 5 km', NULL, 5, 3),
    ('minimum_pay', '130-per-hour', '₹130+ / hr', 130, NULL, 1),
    ('minimum_pay', '150-per-hour', '₹150+ / hr', 150, NULL, 2),
    ('minimum_pay', '175-per-hour', '₹175+ / hr', 175, NULL, 3),
    ('shift_length', 'up-to-4-hours', 'Up to 4 hours', 0, 4, 1),
    ('shift_length', '5-to-6-hours', '5–6 hours', 5, 6, 2),
    ('shift_length', '7-plus-hours', '7+ hours', 7, NULL, 3)
ON CONFLICT (filter_type, slug) DO NOTHING;

-- Bring rows seeded by the earlier list to the new names and order. A row an admin has since
-- renamed or reordered no longer matches its old values and is left alone.
UPDATE business_types bt
SET name = v.new_name, sort_order = v.new_sort, updated_at = now()
FROM (VALUES
    ('hospitality',   'Hospitality',             1,  'Hospitality',                       9),
    ('retail',        'Retail',                  2,  'Retail',                            10),
    ('events',        'Events',                  3,  'Events',                            11),
    ('delivery',      'Delivery',                4,  'Delivery',                          12),
    ('household',     'Household',               5,  'Household',                         1),
    ('office',        'Office',                  6,  'Office',                            7),
    ('restaurant',    'Restaurant / Cafe',       7,  'Restaurant / Cafe',                 13),
    ('hotel',         'Hotel / Guest House',     8,  'Hotel / Guest House',               14),
    ('catering',      'Catering',                9,  'Catering',                          15),
    ('grocery',       'Grocery / Kirana Store',  10, 'Grocery / Kirana Store',            16),
    ('supermarket',   'Supermarket / Mall',      11, 'Supermarket / Mall',                17),
    ('warehouse',     'Warehouse / Logistics',   12, 'Warehouse / Logistics',             18),
    ('manufacturing', 'Factory / Manufacturing', 13, 'Factory / Manufacturing',           19),
    ('construction',  'Construction',            14, 'Construction',                      20),
    ('real-estate',   'Real Estate / Society',   15, 'Real Estate / Property Management', 21),
    ('healthcare',    'Hospital / Clinic',       16, 'Hospital / Clinic',                 22),
    ('education',     'School / Coaching',       17, 'School / Coaching',                 23),
    ('salon',         'Salon / Spa',             18, 'Salon / Spa',                       25),
    ('gym',           'Gym / Fitness',           19, 'Gym / Fitness Center',              26),
    ('cleaning',      'Cleaning / Facility',     20, 'Cleaning / Facility Management',    27),
    ('security',      'Security Services',       21, 'Security Services',                 28),
    ('automobile',    'Automobile / Garage',     22, 'Automobile / Garage',               29),
    ('car-wash',      'Car Wash',                23, 'Car Wash',                          30),
    ('laundry',       'Laundry / Dry Clean',     24, 'Laundry / Dry Cleaning',            31),
    ('bakery',        'Bakery / Sweet Shop',     25, 'Bakery / Sweet Shop',               32),
    ('pharmacy',      'Pharmacy',                26, 'Pharmacy',                          33),
    ('ecommerce',     'E-commerce',              27, 'E-commerce',                        34),
    ('agriculture',   'Farm / Agriculture',      28, 'Farm / Agriculture',                35),
    ('wedding',       'Wedding / Banquet Hall',  29, 'Wedding / Banquet Hall',            36)
) AS v(slug, old_name, old_sort, new_name, new_sort)
WHERE bt.slug = v.slug AND bt.name = v.old_name AND bt.sort_order = v.old_sort;

-- Entities that only carry the legacy work-category get the Business / Work type of the same slug.
UPDATE business_profiles bp
SET business_type_id = bt.id, updated_at = now()
FROM work_categories wc
JOIN business_types bt ON bt.slug = wc.slug
WHERE bp.business_type_id IS NULL AND bp.category_id = wc.id;

-- Profiles that predate multi-select keep their single type as the primary chip.
INSERT INTO business_profile_types (business_profile_id, business_type_id, position)
SELECT bp.id, bp.business_type_id, 0
FROM business_profiles bp
WHERE bp.business_type_id IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM business_profile_types t WHERE t.business_profile_id = bp.id)
ON CONFLICT DO NOTHING;

-- OWNER DECISION: Figma shows an illustrative 5% fee paid by the business on top of worker pay.
INSERT INTO platform_fee_policies (version, percentage, is_active, notes)
SELECT 1, 5.00, true, 'DEV DEFAULT from Figma copy (5% on top of worker pay). Confirm before launch.'
WHERE NOT EXISTS (SELECT 1 FROM platform_fee_policies);

-- Marketplace rules v1: 4% commission from the business, nothing from the worker;
-- ~2% gateway charge paid by the business. Applied once; later versions come from admin.
UPDATE platform_fee_policies SET is_active = false
WHERE is_active AND NOT EXISTS (SELECT 1 FROM platform_fee_policies WHERE version = 2);
INSERT INTO platform_fee_policies (version, percentage, worker_percentage, gateway_percentage, is_active, notes)
SELECT 2, 4.00, 0.00, 2.00, true, 'Rules v1: 4% business commission, workers free, 2% gateway (business).'
WHERE NOT EXISTS (SELECT 1 FROM platform_fee_policies WHERE version = 2);

-- Live Work pricing v1: 4% platform commission, 2% tax on (base amount + commission), 30%
-- extension surcharge. Applied once; later versions come from admin "Live Work Pricing & Charges".
INSERT INTO live_pricing_settings (
    version, commission_pct, tax_pct, tax_label, tax_base, extension_surcharge_pct, is_active,
    changed_by_label, notes
)
SELECT 1, 4.00, 2.00, 'Tax', 'subtotal', 30.00, true, 'system seed',
       'Live Work defaults: 4% commission, 2% tax on base + commission, 30% extension surcharge.'
WHERE NOT EXISTS (SELECT 1 FROM live_pricing_settings);

-- Cancellation rules v1 (docs/marketplace-rules.md §5, §6). Amounts in paise.
INSERT INTO cancellation_policies (version, is_active, notes)
VALUES (1, true, 'Rules v1')
ON CONFLICT (version) DO NOTHING;
INSERT INTO cancellation_policy_tiers (
    policy_version, party, event, hours_from, hours_to, flat_fee_minor, booking_pct,
    fee_cap_minor, worker_share_pct, strike_weight, business_voucher
) VALUES
    (1, 'worker', 'cancel', 12, NULL, 0, 0, NULL, 0, 0, false),
    (1, 'worker', 'cancel', 6, 12, 4900, 0, NULL, 0, 0, false),
    (1, 'worker', 'cancel', 2, 6, 8900, 0, NULL, 0, 0, false),
    (1, 'worker', 'cancel', 0, 2, 14900, 0, NULL, 0, 0.5, true),
    (1, 'worker', 'no_show', 0, NULL, 0, 50, 39900, 0, 1, true),
    (1, 'worker', 'walk_off', 0, NULL, 0, 50, NULL, 0, 0, true),
    (1, 'business', 'cancel', 12, NULL, 0, 0, NULL, 0, 0, false),
    (1, 'business', 'cancel', 6, 12, 0, 50, NULL, 30, 0, false),
    (1, 'business', 'cancel', 2, 6, 0, 70, NULL, 40, 0, false),
    (1, 'business', 'cancel', 0, 2, 0, 100, NULL, 80, 0, false)
ON CONFLICT (policy_version, party, event, hours_from) DO NOTHING;

-- Terms & Conditions (rules in docs/marketplace-rules.md, effective 2026-11-04).
-- A newer version (later effective_date) or an admin edit is never overwritten.
INSERT INTO content_pages (slug, audience, title, body_markdown, effective_date) VALUES
    ('terms', 'worker', 'Terms & Conditions',
     E'## 1. About KaaamNow\nKaaamNow (kaaamnow.in and the KaaamNow apps) is an online platform owned and operated by KAAAMNOW TECHNOLOGY LLP (LLPIN ADE-5354), a limited liability partnership registered in India ("KaaamNow", "we", "us"). It connects people, shops, offices and households who need work done ("Business") with people who want to do that work ("Worker"). KaaamNow is an intermediary. It is not the employer of any Worker, does not supervise or perform the work and does not guarantee its quality. The agreement for the work is between the Business and the Worker. KaaamNow provides matching, booking, payment handling, the fee rules in these terms, and support.\n\nBy creating an account or using KaaamNow you agree to these terms. If you do not agree, do not use KaaamNow.\n\n## 2. Who can use KaaamNow\n- You must be at least 18 years old and able to enter a legally binding agreement in India.\n- Give true and complete details and keep them up to date. Your mobile number is verified by OTP.\n- One person may hold one account. Do not share your account, OTP or login with anyone; you are responsible for everything done from your account.\n- Each account currently works in one role. A Worker profile and a Business profile keep separate history, and you can never book your own work.\n\n## 3. Booking scheduled shifts\n- Booking is instant: when you book a shift your place is confirmed. No approval is needed.\n- You can book until 2 hours before the start, up to 5 upcoming bookings at a time, and never two shifts that overlap.\n- Shifts are shown within about 30 km of your location. A banned account cannot book.\n\n## 4. On the day of a scheduled shift\n- Check-in opens 30 minutes before the start. Be within 200 metres of the workplace and enter the 4-character code the Business gives you.\n- Your location is shared with the Business while you travel to the shift and stops when the shift ends.\n- To finish early, both sides must agree: the side ending the shift enters a one-time PIN shown on the other side''s app.\n- Near the end, the Business may ask for extra time. If you accept, the extra time is paid at 130% of the hourly rate. Extra time not approved in the app is not paid.\n- If you do not check in before the shift ends, the booking is marked as a no-show automatically (see section 7).\n\n## 5. Live Work\n- Live Work requests go to nearby Workers; the first to accept is booked.\n- If nobody accepts, the Business may raise the pay by ₹10, ₹20 or ₹30 (per hour for hourly work, on the task price for task work) and send the request again, up to 3 searches in total. The raised pay is shown on the request, and you receive it minus the 4% platform charge.\n- On arrival, enter the arrival code from the Business to start the work.\n- When the work is done, ask the Business for the completion code and enter it to finish. Hourly work is paid for the time actually worked, up to the booked time plus any extra time you accepted. Task work is paid the full task price.\n\n## 6. Pay and withdrawals\n- You receive the agreed pay minus the 4% platform charge. Scheduled shifts are paid after the Business approves the hours; Live Work is paid when you finish with the completion code (or when it completes automatically after the booked time).\n- Pay goes to your KaaamNow wallet. You can withdraw from ₹100 to a UPI ID or bank account in your own name.\n- Withdrawals are sent by our payment partner. A withdrawal is only complete when the payment partner confirms it.\n- You are responsible for your own income tax. KaaamNow deducts tax only where the law requires it.\n\n## 7. Cancellations, no-shows and walk-offs\nFees are taken from your wallet. If the wallet goes negative, the amount is recovered from your next earnings; you can keep working while it is negative.\n\nScheduled shifts:\n- More than 12 hours before the start: free.\n- 12 to 6 hours before: ₹49.\n- 6 to 2 hours before: ₹89.\n- Less than 2 hours before: ₹149 and ½ strike.\n- No-show (you do not check in before the shift ends): 50% of your pay, up to ₹399, and 1 strike.\n- Walk-off (you leave or refuse to work during the shift): you are paid only for the hours worked, minus 4%, minus a penalty of 50% of the booking amount.\n- If the Business cancels, you get compensation: 30% of your pay (12 to 6 hours before the start), 40% (6 to 2 hours) or 80% (less than 2 hours). If the Business stops the work without reason, you get 80% of your pay.\n\nLive Work:\n- You cancel after accepting, before you start: ₹149 and ½ strike.\n- The Business cancels before you enter the arrival code: the booking ends and you are not paid.\n- You force-cancel after starting (no code needed): you are not paid for the job.\n- The Business force-cancels after you started (no code needed): you get 80% of your pay.\n\n## 8. Strikes\n2 strikes within 90 days: fewer shifts are shown to you for 7 days. 3 strikes within 90 days: your account is banned. You can ask support to review a strike or a ban.\n\n## 9. Your conduct\nYou must not:\n- give false details, impersonate someone or create more than one account;\n- harass, threaten, abuse or discriminate against anyone;\n- ask for or accept payment for KaaamNow bookings outside KaaamNow;\n- fake a check-in, location, code or attendance;\n- post or accept illegal, dangerous or adult work;\n- misuse, copy, scrape or try to break the platform.\nBreaking these rules can lead to fees, strikes, suspension or a permanent ban.\n\n## 10. Safety and emergencies\nEvery booking has an Emergency / Contact support button. In immediate danger, call 112 first. Support can see the booking and both parties and will step in.\n\n## 11. Your data and location\n- We collect your mobile number, name, profile details, photo, ratings, booking and payment history, and the device information needed to run the app.\n- Your location is used to show nearby work and to check attendance. Live location is shared with the other party only while a booked Worker is travelling to or working at the job, and sharing stops when the booking ends.\n- The other party in a booking sees only what is needed for the work (for example name, photo, rating and the work address).\n- Payments and payouts are handled by our licensed payment partners; KaaamNow does not store full card numbers.\n- We do not sell your personal data. We keep data only as long as needed to run KaaamNow and as required by law (for example payment and tax records).\n\n## 12. Ratings\nBusinesses and Workers can rate each other after the work. Ratings must be honest and about the work. We may remove reviews that are abusive, fake or unrelated.\n\n## 13. Disputes and support\nContact support from the booking or by email. Our team reviews the booking, the app records (codes, times, locations and messages) and both sides. Support can waive or change any fee, strike or voucher for a booking, with a recorded reason. Disputes about the quality of the work itself are between the Business and the Worker; support helps both sides and applies these terms.\n\n## 14. Suspension and account deletion\n- We may limit, suspend or close an account that breaks these terms or the law, or puts others at risk. Where possible we tell you why.\n- You can ask to delete your account from your profile in the app or at kaaamnow.in/account-deletion. Open bookings, unpaid amounts or open disputes must be settled first. After deletion your personal details are anonymised; records we must keep by law are retained.\n\n## 15. Limits of responsibility\nKaaamNow is provided "as is". To the extent the law allows, KaaamNow is not responsible for the conduct of Businesses or Workers, for the quality or result of the work, or for injury, loss or damage caused by a party to a booking. Where KaaamNow is responsible, its total liability for a booking is limited to the platform charge it earned on that booking. Nothing in these terms limits rights you have under Indian consumer law that cannot be limited.\n\n## 16. Changes to these terms\nWe may update these terms. When they change, the app shows the new version and you must accept it before your next booking. All amounts and percentages in these terms are the current values; the exact amount is always shown in the app before you confirm.\n\n## 17. Governing law\nThese terms are governed by the laws of India.\n\n## 18. Contact and grievances\nQuestions or complaints: write to legal@kaaamnow.in or support@kaaamnow.in, or use Contact support in the app. KAAAMNOW TECHNOLOGY LLP (LLPIN ADE-5354), 148, 1st Main, 1st Cross, Malleshpallya, 1st floor, Bengaluru, Karnataka 560075, India. We acknowledge complaints within 24 hours and aim to resolve them within 15 days.',
     DATE '2026-11-04'),
    ('terms', 'business', 'Terms & Conditions',
     E'## 1. About KaaamNow\nKaaamNow (kaaamnow.in and the KaaamNow apps) is an online platform owned and operated by KAAAMNOW TECHNOLOGY LLP (LLPIN ADE-5354), a limited liability partnership registered in India ("KaaamNow", "we", "us"). It connects people, shops, offices and households who need work done ("Business") with people who want to do that work ("Worker"). KaaamNow is an intermediary. It is not the employer of any Worker, does not supervise or perform the work and does not guarantee its quality. The agreement for the work is between the Business and the Worker. KaaamNow provides matching, booking, payment handling, the fee rules in these terms, and support.\n\nBy creating an account or using KaaamNow you agree to these terms. If you do not agree, do not use KaaamNow.\n\n## 2. Who can use KaaamNow\n- You must be at least 18 years old and able to enter a legally binding agreement in India.\n- Give true and complete details and keep them up to date. Your mobile number is verified by OTP.\n- One person may hold one account. Do not share your account, OTP or login with anyone; you are responsible for everything done from your account.\n- Each account currently works in one role. A Worker profile and a Business profile keep separate history, and you can never book your own work.\n\n## 3. Posting scheduled shifts\n- A shift must start at least 24 hours after posting and at most 60 days ahead.\n- Describe the work, place, time and pay honestly. The workplace must be safe and the work legal.\n- You pay the full amount when you post: Worker pay + 4% platform charge + the payment gateway charge (about 2%). The money is held until you approve the hours.\n- Workers within about 30 km are notified. Booking is instant until 2 hours before the start. Seats still empty 2 hours before the start are cancelled with a 100% refund for those seats and a free platform charge voucher.\n\n## 4. On the day of a scheduled shift\n- Each booking has a 4-character code shown only to you. Give it to the Worker on arrival; they must be within 200 metres of the workplace to check in.\n- To finish early, both sides must agree with a one-time PIN; you then pay for the hours actually worked.\n- Extra time (overtime) is charged at 130% of the hourly rate, plus the platform and gateway charges, only when you request it and the Worker accepts in the app.\n- After the shift, review and approve the hours. The Worker is paid after approval.\n\n## 5. Live Work\n- You pay first: Worker pay + 4% platform charge + 2% tax on (pay + platform charge). Live Work has no payment gateway charge.\n- Nearby Workers get the request and the first to accept is booked.\n- If no Worker accepts during a search, you choose within 10 minutes: get a full refund, or raise the pay by ₹10, ₹20 or ₹30 (per hour for hourly work, on the task price for task work) and search again. You can search up to 3 times in total and pay only once upfront. The raised amount, with the 4% platform charge and tax on it, is added to your final bill and paid at the end.\n- If you don''t choose within 10 minutes, or nobody accepts after the 3rd search, your payment is refunded in full automatically.\n- Give the Worker the arrival code when they arrive; the work then starts. When the work is done, give the Worker the completion code.\n- Hourly work is billed only for the time actually worked, up to the booked time plus any extra time; the rest of your payment is refunded. Task work is billed at the full task price.\n- Extra time is requested by you, accepted by the Worker and charged at 130% of the hourly rate.\n\n## 6. Payments and refunds\n- Payments are processed by our licensed payment partner. A booking is confirmed only after the payment partner confirms your payment.\n- Refunds go back to the original payment method. How long a refund takes to reach you depends on your bank.\n- On any cancellation the payment gateway charge is not refundable; the platform charge is refunded together with the refundable part of the pay.\n- Promo codes and vouchers apply only as shown in the app and cannot be exchanged for cash.\n\n## 7. Cancellations and no-shows\nScheduled shifts (percent of the Worker pay; part of it goes to the Worker):\n- No Worker booked yet: free.\n- More than 12 hours before the start: free.\n- 12 to 6 hours before: 50% (30% goes to the Worker).\n- 6 to 2 hours before: 70% (40% goes to the Worker).\n- Less than 2 hours before: 100% (80% goes to the Worker).\n- If you stop the work or refuse the Worker without reason: you pay 100%; the Worker gets 80%.\n- If a Worker cancels less than 2 hours before, does not show up or walks off, you get a refund for that seat and a free platform charge voucher. A Worker who has not checked in 30 minutes after the start can be marked as a no-show; if nobody checks in before the shift ends, it is marked automatically.\n\nLive Work:\n- Before the Worker enters the arrival code (even after they accepted): free, full refund.\n- The Worker cancels before starting: no charge; we look for another Worker.\n- You force-cancel after the Worker started (no code needed): you pay 100%. "End work" without the completion code counts as a force cancel.\n- The Worker force-cancels after starting: you are not charged (full refund) and you get a free platform charge voucher.\n\n## 8. Free platform charge voucher\nThe voucher waives the platform charge and the payment gateway charge on your next booking. It is valid for 60 days, cannot be transferred and is not cash.\n\n## 9. Your conduct\nYou must not:\n- give false details, impersonate someone or create more than one account;\n- harass, threaten, abuse or discriminate against anyone;\n- ask for or accept payment for KaaamNow bookings outside KaaamNow;\n- fake a check-in, location, code or attendance;\n- post or accept illegal, dangerous or adult work;\n- misuse, copy, scrape or try to break the platform.\nBreaking these rules can lead to fees, strikes, suspension or a permanent ban.\n\n## 10. Safety and emergencies\nEvery booking has an Emergency / Contact support button. In immediate danger, call 112 first. Support can see the booking and both parties and will step in.\n\n## 11. Your data and location\n- We collect your mobile number, name, profile details, photo, ratings, booking and payment history, and the device information needed to run the app.\n- Your location is used to show nearby work and to check attendance. Live location is shared with the other party only while a booked Worker is travelling to or working at the job, and sharing stops when the booking ends.\n- The other party in a booking sees only what is needed for the work (for example name, photo, rating and the work address).\n- Payments and payouts are handled by our licensed payment partners; KaaamNow does not store full card numbers.\n- We do not sell your personal data. We keep data only as long as needed to run KaaamNow and as required by law (for example payment and tax records).\n\n## 12. Ratings\nBusinesses and Workers can rate each other after the work. Ratings must be honest and about the work. We may remove reviews that are abusive, fake or unrelated.\n\n## 13. Disputes and support\nContact support from the booking or by email. Our team reviews the booking, the app records (codes, times, locations and messages) and both sides. Support can waive or change any fee, strike or voucher for a booking, with a recorded reason. Disputes about the quality of the work itself are between the Business and the Worker; support helps both sides and applies these terms.\n\n## 14. Suspension and account deletion\n- We may limit, suspend or close an account that breaks these terms or the law, or puts others at risk. Where possible we tell you why.\n- You can ask to delete your account from your profile in the app or at kaaamnow.in/account-deletion. Open bookings, unpaid amounts or open disputes must be settled first. After deletion your personal details are anonymised; records we must keep by law are retained.\n\n## 15. Limits of responsibility\nKaaamNow is provided "as is". To the extent the law allows, KaaamNow is not responsible for the conduct of Businesses or Workers, for the quality or result of the work, or for injury, loss or damage caused by a party to a booking. Where KaaamNow is responsible, its total liability for a booking is limited to the platform charge it earned on that booking. Nothing in these terms limits rights you have under Indian consumer law that cannot be limited.\n\n## 16. Changes to these terms\nWe may update these terms. When they change, the app shows the new version and you must accept it before your next booking. All amounts and percentages in these terms are the current values; the exact amount is always shown in the app before you confirm.\n\n## 17. Governing law\nThese terms are governed by the laws of India.\n\n## 18. Contact and grievances\nQuestions or complaints: write to legal@kaaamnow.in or support@kaaamnow.in, or use Contact support in the app. KAAAMNOW TECHNOLOGY LLP (LLPIN ADE-5354), 148, 1st Main, 1st Cross, Malleshpallya, 1st floor, Bengaluru, Karnataka 560075, India. We acknowledge complaints within 24 hours and aim to resolve them within 15 days.',
     DATE '2026-11-04')
ON CONFLICT (slug, audience) DO UPDATE SET
    title = EXCLUDED.title,
    body_markdown = EXCLUDED.body_markdown,
    effective_date = EXCLUDED.effective_date,
    updated_at = now()
WHERE content_pages.effective_date < EXCLUDED.effective_date
   OR (content_pages.effective_date = EXCLUDED.effective_date
       AND md5(content_pages.body_markdown) IN (
           '1ff9ad5ca7f3953c76e6325c416527e0', '89b264cd5d3457ba430954c937b2293d',
           'a4c4c2ef16282afa6f77c082f72be320', 'f761e11fc448c9a1ac436000a17fc63c',
           '5782aa6a327b55c7cb3f515207c9dcce', '76be2ee6d789e33aabad39dbfc8f70b3'));

-- FAQ & Help
INSERT INTO faq_entries (audience, question, answer, sort_order) VALUES
    ('worker', 'How do I get paid?',
     'After you check out, the business confirms the shift and your earnings are sent to your UPI or bank account within 24 hours.', 1),
    ('worker', 'How do I cancel a shift?',
     'Open My shifts, choose the shift and tap Cancel. Cancelling less than 12 hours before the start may affect your rating.', 2),
    ('worker', 'How does check-in work?',
     'When you are near the workplace, open the shift and enter the workplace code from your shift lead. Your location is used only to verify attendance.', 3),
    ('worker', 'What if the business doesn’t show up?',
     'Use “I need help checking in” on the shift. Our team will contact the business and keep your earnings safe.', 4),
    ('worker', 'How are ratings calculated?',
     'Your rating is the average of the stars businesses give you after each completed shift.', 5),
    ('business', 'How do I pay for a shift?',
     'After workers check out, review attendance and confirm the final shift cost. Pay with Google Pay, Paytm, UPI QR or card.', 1),
    ('business', 'How do I cancel a shift?',
     'Open Shifts, choose the shift and tap Cancel. Booked workers are notified immediately.', 2),
    ('business', 'How does check-in work?',
     'Each shift has a workplace code. Share it with workers on arrival; they must also be near your workplace to check in.', 3),
    ('business', 'What if a worker doesn’t show up?',
     'After the start time you can mark the worker as a no-show from the roster. You are not charged for no-shows.', 4),
    ('business', 'How are ratings calculated?',
     'Your rating is the average of the stars workers give you after each completed shift.', 5)
ON CONFLICT (audience, question) DO NOTHING;

-- FAQ answers that matched the old rules; only the untouched seed text is replaced.
UPDATE faq_entries SET answer = 'Scheduled shifts: after you check out and the business approves the shift. Live Work: as soon as you finish with the completion code from the business. You receive your pay minus the 4% platform charge, and can withdraw it to your UPI or bank account.', updated_at = now()
WHERE audience = 'worker' AND question = 'How do I get paid?'
  AND answer = 'After you check out, the business confirms the shift and your earnings are sent to your UPI or bank account within 24 hours.';
UPDATE faq_entries SET answer = 'Open the booking and tap Cancel. You see the exact fee before you confirm. Scheduled shifts are free to cancel more than 12 hours before the start; later cancellations cost a fee and, inside 2 hours, a strike. In Live Work, once you have started you can Force cancel without a code, but you are not paid for that job.', updated_at = now()
WHERE audience = 'worker' AND question = 'How do I cancel a shift?'
  AND answer = 'Open My shifts, choose the shift and tap Cancel. Cancelling less than 12 hours before the start may affect your rating.';
UPDATE faq_entries SET answer = 'You pay when you post. Scheduled shifts: Worker pay + 4% platform charge + payment gateway charge, held until the shift is approved. Live Work: Worker pay + 4% platform charge + 2% tax; hourly work is billed only for the time worked and the rest is refunded.', updated_at = now()
WHERE audience = 'business' AND question = 'How do I pay for a shift?'
  AND answer = 'After workers check out, review attendance and confirm the final shift cost. Pay with Google Pay, Paytm, UPI QR or card.';
UPDATE faq_entries SET answer = 'Open the booking and tap Cancel. You see the exact charge and refund before you confirm. In Live Work, once the Worker has started you can Force cancel without a code: you pay the full amount and the Worker gets 80% of the pay.', updated_at = now()
WHERE audience = 'business' AND question = 'How do I cancel a shift?'
  AND answer = 'Open Shifts, choose the shift and tap Cancel. Booked workers are notified immediately.';
UPDATE faq_entries SET answer = 'After the start time you can mark the worker as a no-show from the roster. You get a refund for that Worker and a free platform charge voucher for your next booking.', updated_at = now()
WHERE audience = 'business' AND question = 'What if a worker doesn’t show up?'
  AND answer = 'After the start time you can mark the worker as a no-show from the roster. You are not charged for no-shows.';

-- Launch FAQ (2026-11-04): answers only replace untouched earlier seed text.
UPDATE faq_entries SET answer = 'Scheduled shifts: after you check out and the business approves the hours. Live Work: as soon as you enter the completion code from the business. Your pay minus the 4% platform charge goes to your KaaamNow wallet, and you can withdraw from ₹100 to a UPI ID or bank account in your name.', updated_at = now()
WHERE audience = 'worker' AND question = 'How do I get paid?'
  AND answer IN ('Scheduled shifts: after you check out and the business approves the shift. Live Work: as soon as you finish with the completion code from the business. You receive your pay minus the 4% platform charge, and can withdraw it to your UPI or bank account.');
UPDATE faq_entries SET answer = 'Open the booking and tap Cancel; you see the exact fee before you confirm. Scheduled shifts: free more than 12 hours before the start, ₹49 at 12–6 hours, ₹89 at 6–2 hours, and ₹149 plus ½ strike inside 2 hours. In Live Work, cancelling after you accept costs ₹149 plus ½ strike, and once you have started you can Force cancel without a code, but you are not paid for that job.', updated_at = now()
WHERE audience = 'worker' AND question = 'How do I cancel a shift?'
  AND answer IN ('Open the booking and tap Cancel. You see the exact fee before you confirm. Scheduled shifts are free to cancel more than 12 hours before the start; later cancellations cost a fee and, inside 2 hours, a strike. In Live Work, once you have started you can Force cancel without a code, but you are not paid for that job.');
UPDATE faq_entries SET answer = 'Check-in opens 30 minutes before the start. Be within 200 metres of the workplace, open the booking and enter the 4-character code the business gives you. Your location is used only to confirm you are at the workplace.', updated_at = now()
WHERE audience = 'worker' AND question = 'How does check-in work?'
  AND answer IN ('When you are near the workplace, open the shift and enter the workplace code from your shift lead. Your location is used only to verify attendance.');
UPDATE faq_entries SET answer = 'Use “I need help checking in” on the booking, or Emergency / Contact support. Our team contacts the business. If the business cancels late you get compensation: 30%, 40% or 80% of your pay depending on how close to the start it was.', updated_at = now()
WHERE audience = 'worker' AND question = 'What if the business doesn’t show up?'
  AND answer IN ('Use “I need help checking in” on the shift. Our team will contact the business and keep your earnings safe.');
UPDATE faq_entries SET answer = 'Live Work is instant work nearby. The business has already paid; the first Worker to accept is booked. Enter the arrival code when you reach, and the completion code from the business when you finish. Hourly work is paid for the time worked; task work is paid the full price. If nobody accepts, the business can raise the pay and send the request again, so the pay shown on a request may be higher.', updated_at = now()
WHERE audience = 'worker' AND question = 'What is Live Work?'
  AND answer IN ('Live Work is instant work nearby. The business has already paid; the first Worker to accept is booked. Enter the arrival code when you reach, and the completion code from the business when you finish. Hourly work is paid for the time worked; task work is paid the full price.');
UPDATE faq_entries SET answer = 'You pay when you post, through our payment partner. Scheduled shifts: Worker pay + 4% platform charge + payment gateway charge (about 2%), held until you approve the hours. Live Work: Worker pay + 4% platform charge + 2% tax; hourly work is billed only for the time worked and the rest is refunded.', updated_at = now()
WHERE audience = 'business' AND question = 'How do I pay for a shift?'
  AND answer IN ('You pay when you post. Scheduled shifts: Worker pay + 4% platform charge + payment gateway charge, held until the shift is approved. Live Work: Worker pay + 4% platform charge + 2% tax; hourly work is billed only for the time worked and the rest is refunded.');
UPDATE faq_entries SET answer = 'Open the booking and tap Cancel; you see the exact charge and refund before you confirm. Scheduled shifts are free with no Worker booked or more than 12 hours before the start; after that you pay 50% (12–6 hours), 70% (6–2 hours) or 100% (under 2 hours) of the Worker pay, and part of it goes to the Worker. Live Work is free until the Worker enters the arrival code; after that a Force cancel costs the full amount and the Worker gets 80% of the pay.', updated_at = now()
WHERE audience = 'business' AND question = 'How do I cancel a shift?'
  AND answer IN ('Open the booking and tap Cancel. You see the exact charge and refund before you confirm. In Live Work, once the Worker has started you can Force cancel without a code: you pay the full amount and the Worker gets 80% of the pay.');
UPDATE faq_entries SET answer = 'Each booking has a 4-character code shown only to you. Give it to the Worker when they arrive; they must be within 200 metres of your workplace to check in.', updated_at = now()
WHERE audience = 'business' AND question = 'How does check-in work?'
  AND answer IN ('Each shift has a workplace code. Share it with workers on arrival; they must also be near your workplace to check in.');
UPDATE faq_entries SET answer = 'If the Worker has not checked in 30 minutes after the start, you can mark them as a no-show from the roster. If nobody checks in before the shift ends, it is marked automatically. Either way you get a refund for that seat and a free platform charge voucher for your next booking.', updated_at = now()
WHERE audience = 'business' AND question = 'What if a worker doesn’t show up?'
  AND answer IN ('After the start time you can mark the worker as a no-show from the roster. You get a refund for that Worker and a free platform charge voucher for your next booking.');
UPDATE faq_entries SET answer = 'Live Work finds a Worker nearby right now. You pay first, nearby Workers get the request and the first to accept is booked. Give the arrival code when they reach and the completion code when the work is done. If no Worker accepts, you can get a full refund or raise the pay and search again (up to 3 searches).', updated_at = now()
WHERE audience = 'business' AND question = 'What is Live Work?'
  AND answer IN ('Live Work finds a Worker nearby right now. You pay first, nearby Workers get the request and the first to accept is booked. Give the arrival code when they reach and the completion code when the work is done. If no Worker is found in time, you get a full refund.');
INSERT INTO faq_entries (audience, question, answer, sort_order) VALUES
    ('worker', 'What happens if I miss a shift?',
     'If you don’t check in before the shift ends, the booking is marked as a no-show automatically. You pay 50% of the shift pay (up to ₹399) from your wallet and get 1 strike. If you can’t make it, cancel as early as you can: it is free more than 12 hours before the start.', 6),
    ('worker', 'What are strikes?',
     'You get ½ strike for cancelling a scheduled shift less than 2 hours before the start or a Live booking after accepting, and 1 strike for a no-show. 2 strikes within 90 days means fewer shifts are shown to you for 7 days; 3 strikes within 90 days bans the account. You can ask support to review a strike.', 7),
    ('worker', 'What is Live Work?',
     'Live Work is instant work nearby. The business has already paid; the first Worker to accept is booked. Enter the arrival code when you reach, and the completion code from the business when you finish. Hourly work is paid for the time worked; task work is paid the full price. If nobody accepts, the business can raise the pay and send the request again, so the pay shown on a request may be higher.', 8),
    ('worker', 'How many shifts can I book?',
     'Up to 5 upcoming bookings at a time, and none of them can overlap. Booking closes 2 hours before the start. Booking is instant: your place is confirmed straight away.', 9),
    ('worker', 'Why is my wallet balance negative?',
     'Cancellation and no-show fees are taken from your wallet. If it doesn’t have enough, the balance goes negative and is recovered from your next earnings. You can keep booking and working while it is negative.', 10),
    ('worker', 'Why do I need to share my location?',
     'Your location is used to show work near you and to confirm you are at the workplace when you check in. The business sees your live location only while you are travelling to or working at their booking, and sharing stops when the booking ends.', 11),
    ('worker', 'How do I delete my account?',
     'Request it from your profile in the KaaamNow app, or at kaaamnow.in/account-deletion. Open bookings, a negative balance or open disputes must be settled first. Your personal details are then anonymised.', 12),
    ('worker', 'How do I contact support?',
     'Use Emergency / Contact support on any booking, or write to support@kaaamnow.in or help@kaaamnow.in.', 13),
    ('business', 'How far ahead can I post a shift?',
     'A scheduled shift must start at least 24 hours after you post it and no more than 60 days ahead. For work you need right now, use Live Work.', 6),
    ('business', 'What happens to seats nobody books?',
     'Workers can book until 2 hours before the start. Seats still empty at that point are cancelled with a 100% refund for those seats, and you get a free platform charge voucher. Booked seats go ahead as normal.', 7),
    ('business', 'What is Live Work?',
     'Live Work finds a Worker nearby right now. You pay first, nearby Workers get the request and the first to accept is booked. Give the arrival code when they reach and the completion code when the work is done. If no Worker accepts, you can get a full refund or raise the pay and search again (up to 3 searches).', 8),
    ('business', 'What if no Worker accepts my Live request?',
     'After each search you have 10 minutes to choose: get a full refund, or add ₹10, ₹20 or ₹30 (per hour for hourly work, on the price for task work) and search again. You can search up to 3 times and pay only once upfront; the extra amount, with the 4% platform charge and tax on it, is added to your final bill. If you don’t choose in time, or nobody accepts after the 3rd search, your payment is refunded in full automatically.', 9),
    ('business', 'How does extra time work?',
     'Near the end of the work you can ask for extra time. If the Worker accepts in the app, it is charged at 130% of the hourly rate. Extra time not agreed in the app is not charged or paid.', 10),
    ('business', 'Can a shift end early?',
     'Yes, if both sides agree. The side ending the shift enters a one-time PIN shown on the other side’s app, and you pay only for the hours worked. Stopping the work without reason costs 100% of the booking, and the Worker gets 80%.', 11),
    ('business', 'What is the free platform charge voucher?',
     'You get it when a Worker cancels late, doesn’t show up or walks off, or when seats go unfilled. It waives the platform charge and the payment gateway charge on your next booking, is valid for 60 days and is not cash.', 12),
    ('business', 'How do I delete my account?',
     'Request it from your profile in the KaaamNow app, or at kaaamnow.in/account-deletion. Open bookings, unpaid amounts or open disputes must be settled first. Your personal details are then anonymised.', 13),
    ('business', 'How do I contact support?',
     'Use Emergency / Contact support on any booking, or write to support@kaaamnow.in or help@kaaamnow.in.', 14)
ON CONFLICT (audience, question) DO NOTHING;

UPDATE content_pages
SET body_markdown = replace(
        replace(body_markdown, 'sumit.pandey@kaaamnow.in', 'legal@kaaamnow.in'),
        'anishasriwastav53@gmail.com', 'support@kaaamnow.in'),
    updated_at = now()
WHERE body_markdown LIKE '%sumit.pandey@kaaamnow.in%'
   OR body_markdown LIKE '%anishasriwastav53@gmail.com%';

UPDATE faq_entries
SET answer = replace(
        replace(answer, 'sumit.pandey@kaaamnow.in', 'support@kaaamnow.in'),
        'anishasriwastav53@gmail.com', 'help@kaaamnow.in'),
    updated_at = now()
WHERE answer LIKE '%sumit.pandey@kaaamnow.in%'
   OR answer LIKE '%anishasriwastav53@gmail.com%';

UPDATE faq_entries
SET slug = left(trim(BOTH '-' FROM lower(regexp_replace(question, '[^a-zA-Z0-9]+', '-', 'g'))), 64)
WHERE slug IS NULL;

-- Login, signup, and completed-job messages.
-- Untouched previous defaults are replaced. An edited row stays and still wins.
DELETE FROM customer_messages
WHERE is_active
  AND (event, language_code, channel, audience, subject, body) IN (
    ('login', 'en', 'whatsapp', 'worker', '👀 LOOK WHO''S BACK!', '{greeting}
{hype}
Your {role} account just popped on at {when}.
You? Welcome back, let''s find some kaam.
Not you? Don''t ignore it. Message {support} and we''ll help secure the account. 🛡️
{voice}
{closer}'),
    ('login', 'en', 'email', 'worker', '👀 {name}, LOOK WHO''S BACK!', '{greeting}

{hype}

Your {role} account just came alive at {when}.

If that was you, welcome back. Fresh work is out there, and today can still be a good one.

If this wasn''t you, don''t ignore it. Write to {support} and we''ll help you secure the account. 🛡️

{voice}

{closer}

Lots of loveeeeee,
Team KaaamNow ❤️'),
    ('login', 'en', 'whatsapp', 'business', '👀 The crew missed you!', '{greeting}
{hype}
Your {role} account just popped on at {when}.
You? Your workers and jobs are still waiting.
Not you? Message {support}. We''ll help secure the account. 🛡️
{voice}
{closer}'),
    ('login', 'en', 'email', 'business', '👀 {name}, the crew missed you!', '{greeting}

{hype}

Your {role} account just came alive at {when}.

If that was you, welcome back. Your workers and the jobs you left are still right there.

If this wasn''t you, don''t ignore it. Write to {support} and we''ll help you secure the account. 🛡️

{voice}

{closer}

Lots of loveeeeee,
Team KaaamNow ❤️'),
    ('signup', 'en', 'whatsapp', 'worker', '🎉 YOU''RE IN!', '{greeting}
{hype}
You''re in. {role} account is LIVE. 🚀
Go peek at the kaam that fits you.
Stuck? {support}
{voice}
{closer}'),
    ('signup', 'en', 'email', 'worker', '🎉 IT''S OFFICIAL, {name}!', '{greeting}

{hype}

You just joined the KaaamNow family as a {role}.

The account is live, and a whole stretch of work is waiting to be explored. New jobs, new people, and a real chance to make the day count.

So what are we waiting for? Go look around. If you get stuck, write to {support}.

{voice}

{closer}

Lots of loveeeeee,
Team KaaamNow ❤️'),
    ('signup', 'en', 'whatsapp', 'business', '🎉 Your business is IN!', '{greeting}
{hype}
{role} account is LIVE. 🚀
Workers are one tap away when the job is ready.
Stuck? {support}
{voice}
{closer}'),
    ('signup', 'en', 'email', 'business', '🎉 {name}, your business just joined!', '{greeting}

{hype}

You just brought a {role} onto KaaamNow, and that is a big yes.

From here you can reach workers who can actually do the job, and keep the work moving with them.

When you''re ready, put the work up. Need a hand? {support}.

{voice}

{closer}

Lots of loveeeeee,
Team KaaamNow ❤️'),
    ('login', 'hi', 'whatsapp', 'worker', '👀 देखो कौन आ गया!', '{greeting}
{hype}
तुम्हारा {role} अकाउंट {when} पर जल उठा।
तुम थे? वापसी मुबारक, चलो कोई काम ढूँढते हैं।
तुम नहीं थे? छोड़ना मत। {support} पर लिखो, अकाउंट सुरक्षित करेंगे। 🛡️
{voice}
{closer}'),
    ('login', 'hi', 'email', 'worker', '👀 {name}, देखो कौन आ गया!', '{greeting}

{hype}

तुम्हारा {role} अकाउंट {when} पर जल उठा।

अगर यह तुम थे, तो वापसी मुबारक। नया काम इधर-उधर पड़ा है, और आज अभी भी शानदार हो सकता है।

अगर यह तुम नहीं थे, तो नज़रअंदाज़ मत करना। {support} पर लिखो। हम अकाउंट सुरक्षित करने में मदद करेंगे। 🛡️

{voice}

{closer}

प्यार सहित,
टीम KaaamNow ❤️'),
    ('login', 'hi', 'whatsapp', 'business', '👀 टीम तुम्हें याद कर रही थी!', '{greeting}
{hype}
तुम्हारा {role} अकाउंट {when} पर जल उठा।
तुम थे? तुम्हारे वर्कर और काम वहीं इंतज़ार कर रहे हैं।
तुम नहीं थे? {support} पर लिखो। अकाउंट सुरक्षित करेंगे। 🛡️
{voice}
{closer}'),
    ('login', 'hi', 'email', 'business', '👀 {name}, टीम तुम्हें याद कर रही थी!', '{greeting}

{hype}

तुम्हारा {role} अकाउंट {when} पर जल उठा।

अगर यह तुम थे, तो वापसी मुबारक। तुम्हारे वर्कर और जो काम तुमने छोड़ा था, वहीँ खड़े हैं।

अगर यह तुम नहीं थे, तो नज़रअंदाज़ मत करना। {support} पर लिखो। हम अकाउंट सुरक्षित करने में मदद करेंगे। 🛡️

{voice}

{closer}

प्यार सहित,
टीम KaaamNow ❤️'),
    ('signup', 'hi', 'whatsapp', 'worker', '🎉 तुम अंदर हो!', '{greeting}
{hype}
तुम आ गए। {role} अकाउंट LIVE है। 🚀
अपने लायक काम झाँक कर देखो।
अटको तो {support}
{voice}
{closer}'),
    ('signup', 'hi', 'email', 'worker', '🎉 हो गया {name}, तुम अंदर हो!', '{greeting}

{hype}

तुम KaaamNow परिवार में {role} बनकर आ गए हो।

अकाउंट चालू है, और ढेर सारा काम घूमने का इंतज़ार कर रहा है। नए काम, नए लोग, और दिन को यादगार बनाने का मौका।

तो इंतज़ार किस बात का? इधर-उधर देखो। अटक जाओ तो {support} पर लिख देना।

{voice}

{closer}

प्यार सहित,
टीम KaaamNow ❤️'),
    ('signup', 'hi', 'whatsapp', 'business', '🎉 बिज़नेस आ गया!', '{greeting}
{hype}
{role} अकाउंट LIVE है। 🚀
काम तैयार हो तो वर्कर एक टैप दूर हैं।
अटको तो {support}
{voice}
{closer}'),
    ('signup', 'hi', 'email', 'business', '🎉 {name}, बिज़नेस आ गया!', '{greeting}

{hype}

तुम अपना {role} KaaamNow पर ले आए। यह बड़ा हाँ है।

यहाँ से उन वर्कर तक पहुँच सकते हो जो काम सच में कर सकते हैं, और उनके साथ काम आगे बढ़ा सकते हो।

जब तैयार हो, काम डालो। हाथ चाहिए तो {support}।

{voice}

{closer}

प्यार सहित,
टीम KaaamNow ❤️'),
    ('login', 'ta', 'whatsapp', 'worker', '👀 யார் வந்துருக்காங்க!', '{greeting}
{hype}
உங்க {role} அக்கவுண்ட் {when}-க்கு ஆன் ஆச்சு.
நீங்க தான்? வாங்க, வேலை பார்ப்போம்.
நீங்க இல்லனா விடாதீங்க. {support}-க்கு எழுதுங்க. அக்கவுண்ட்டை பாதுகாக்க உதவுவோம். 🛡️
{voice}
{closer}'),
    ('login', 'ta', 'email', 'worker', '👀 {name}, யார் வந்துருக்காங்க!', '{greeting}

{hype}

உங்க {role} அக்கவுண்ட் {when}-க்கு ஆன் ஆச்சு.

நீங்க தான் என்றால் மீண்டும் வரவேற்கிறோம். புது வேலை வெளியே காத்திருக்கு, இன்னிக்கியும் நல்ல நாளா ஆகலாம்.

நீங்க இல்லனா அதை விடாதீங்க. {support}-க்கு எழுதுங்க. அக்கவுண்ட்டை பாதுகாக்க உதவுவோம். 🛡️

{voice}

{closer}

அன்புடன்,
KaaamNow குழு ❤️'),
    ('login', 'ta', 'whatsapp', 'business', '👀 குழு உங்களை மிஸ் பண்ணுச்சு!', '{greeting}
{hype}
உங்க {role} அக்கவுண்ட் {when}-க்கு ஆன் ஆச்சு.
நீங்க தான்? வொர்க்கர்களும் வேலைகளும் அங்கேயே காத்திருக்காங்க.
நீங்க இல்லனா {support}-க்கு எழுதுங்க. அக்கவுண்ட்டை பாதுகாக்க உதவுவோம். 🛡️
{voice}
{closer}'),
    ('login', 'ta', 'email', 'business', '👀 {name}, குழு உங்களை மிஸ் பண்ணுச்சு!', '{greeting}

{hype}

உங்க {role} அக்கவுண்ட் {when}-க்கு ஆன் ஆச்சு.

நீங்க தான் என்றால் மீண்டும் வரவேற்கிறோம். வொர்க்கர்களும் நீங்க விட்ட வேலைகளும் அங்கேயே இருக்காங்க.

நீங்க இல்லனா அதை விடாதீங்க. {support}-க்கு எழுதுங்க. அக்கவுண்ட்டை பாதுகாக்க உதவுவோம். 🛡️

{voice}

{closer}

அன்புடன்,
KaaamNow குழு ❤️'),
    ('signup', 'ta', 'whatsapp', 'worker', '🎉 நீங்க உள்ளே!', '{greeting}
{hype}
நீங்க உள்ளே. {role} அக்கவுண்ட் LIVE. 🚀
உங்களுக்குப் பொருந்தும் வேலையை ஒரு பார்வை பாருங்க.
மாட்டினா {support}
{voice}
{closer}'),
    ('signup', 'ta', 'email', 'worker', '🎉 ஆஃபிஷியல் {name}, நீங்க உள்ளே!', '{greeting}

{hype}

நீங்க KaaamNow குடும்பத்துல {role} ஆக சேர்ந்தீங்க.

அக்கவுண்ட் ஆன் ஆச்சு. பார்க்க வேலையும், புது ஆளும், இந்த நாளை நினைவில் வைக்க வாய்ப்பும் இருக்கு.

இன்னும் எதற்கு காத்திருக்கீங்க? சுத்தி பாருங்க. மாட்டினா {support}-க்கு எழுதுங்க.

{voice}

{closer}

அன்புடன்,
KaaamNow குழு ❤️'),
    ('signup', 'ta', 'whatsapp', 'business', '🎉 பிஸினஸ் உள்ளே வந்துடுச்சு!', '{greeting}
{hype}
{role} அக்கவுண்ட் LIVE. 🚀
வேலை தயாரானதும் வொர்க்கர் ஒரு டேப் தூரம்.
மாட்டினா {support}
{voice}
{closer}'),
    ('signup', 'ta', 'email', 'business', '🎉 {name}, பிஸினஸ் உள்ளே வந்துடுச்சு!', '{greeting}

{hype}

நீங்க ஒரு {role}-ஐ KaaamNow-க்கு கொண்டு வந்தீங்க. அது பெரிய ஆமாம்.

இங்கிருந்து வேலையை உண்மையா செய்யும் வொர்க்கர்களை அழைக்கலாம், அவங்களோட வேலையை நகர்த்தலாம்.

தயாரானதும் வேலையை போடுங்க. உதவி வேணும்னா {support}.

{voice}

{closer}

அன்புடன்,
KaaamNow குழு ❤️'),
    ('login', 'te', 'whatsapp', 'worker', '👀 ఎవరొచ్చారో!', '{greeting}
{hype}
మీ {role} ఖాతా {when}కి ఆన్ అయ్యింది.
మీరేనా? రండి, పని చూద్దాం.
మీరు కాకపోతే వదిలేయకండి. {support}కి రాయండి. ఖాతాను సురక్షితం చేస్తాం. 🛡️
{voice}
{closer}'),
    ('login', 'te', 'email', 'worker', '👀 {name}, ఎవరొచ్చారో!', '{greeting}

{hype}

మీ {role} ఖాతా {when}కి ఆన్ అయ్యింది.

మీరే అయితే మళ్లీ స్వాగతం. కొత్త పని బయట ఉంది, ఈ రోజు ఇంకా బాగా ఉండొచ్చు.

మీరు కాకపోతే వదిలేయకండి. {support}కి రాయండి. ఖాతాను సురక్షితం చేయడంలో సహాయం చేస్తాం. 🛡️

{voice}

{closer}

ప్రేమతో,
KaaamNow బృందం ❤️'),
    ('login', 'te', 'whatsapp', 'business', '👀 టీమ్ మిమ్మల్ని మిస్ చేసింది!', '{greeting}
{hype}
మీ {role} ఖాతా {when}కి ఆన్ అయ్యింది.
మీరేనా? వర్కర్లు మరియు పనులు అక్కడే ఉన్నాయి.
మీరు కాకపోతే {support}కి రాయండి. ఖాతాను సురక్షితం చేస్తాం. 🛡️
{voice}
{closer}'),
    ('login', 'te', 'email', 'business', '👀 {name}, టీమ్ మిమ్మల్ని మిస్ చేసింది!', '{greeting}

{hype}

మీ {role} ఖాతా {when}కి ఆన్ అయ్యింది.

మీరే అయితే మళ్లీ స్వాగతం. వర్కర్లు మరియు మీరు వదిలిన పనులు అక్కడే ఉన్నాయి.

మీరు కాకపోతే వదిలేయకండి. {support}కి రాయండి. ఖాతాను సురక్షితం చేయడంలో సహాయం చేస్తాం. 🛡️

{voice}

{closer}

ప్రేమతో,
KaaamNow బృందం ❤️'),
    ('signup', 'te', 'whatsapp', 'worker', '🎉 మీరు లోపల!', '{greeting}
{hype}
మీరు లోపల. {role} ఖాతా LIVE. 🚀
మీకు సరిపడే పనిని ఒకసారి చూడండి.
ఇరుక్కుంటే {support}
{voice}
{closer}'),
    ('signup', 'te', 'email', 'worker', '🎉 అధికారికం {name}, మీరు లోపల!', '{greeting}

{hype}

మీరు KaaamNow కుటుంబంలో {role}గా చేరారు.

ఖాతా ఆన్ అయింది. చూడటానికి పని, కొత్త మనుషులు, ఈ రోజును గుర్తుంచుకునే అవకాశం ఉంది.

ఇంకా దేనికి ఎదురు చూస్తున్నారు? చుట్టూ చూడండి. ఇరుక్కుంటే {support}కి రాయండి.

{voice}

{closer}

ప్రేమతో,
KaaamNow బృందం ❤️'),
    ('signup', 'te', 'whatsapp', 'business', '🎉 బిజినెస్ లోపలకి వచ్చేసింది!', '{greeting}
{hype}
{role} ఖాతా LIVE. 🚀
పని సిద్ధమైతే వర్కర్ ఒక ట్యాప్ దూరం.
ఇరుక్కుంటే {support}
{voice}
{closer}'),
    ('signup', 'te', 'email', 'business', '🎉 {name}, బిజినెస్ లోపలకి వచ్చేసింది!', '{greeting}

{hype}

మీరు ఒక {role}ని KaaamNowకి తీసుకొచ్చారు. అది పెద్ద అవును.

ఇక్కడి నుంచి పని నిజంగా చేసే వర్కర్లను చేరుకోవచ్చు, వాళ్లతో పనిని ముందుకు తీసుకెళ్లొచ్చు.

సిద్ధమైతే పని పెట్టండి. సాయం కావాలంటే {support}.

{voice}

{closer}

ప్రేమతో,
KaaamNow బృందం ❤️'),
    ('login', 'kn', 'whatsapp', 'worker', '👀 ಯಾರು ಬಂದಿದ್ದಾರೆ!', '{greeting}
{hype}
ನಿಮ್ಮ {role} ಖಾತೆ {when}ಗೆ ಆನ್ ಆಯ್ತು.
ನೀವೇನಾ? ಬನ್ನಿ, ಕೆಲಸ ನೋಡೋಣ.
ನೀವಲ್ಲದಿದ್ದರೆ ಬಿಡಬೇಡಿ. {support}ಗೆ ಬರೆಯಿರಿ. ಖಾತೆಯನ್ನು ಸುರಕ್ಷಿತವಾಗಿಡ್ತೇವೆ. 🛡️
{voice}
{closer}'),
    ('login', 'kn', 'email', 'worker', '👀 {name}, ಯಾರು ಬಂದಿದ್ದಾರೆ!', '{greeting}

{hype}

ನಿಮ್ಮ {role} ಖಾತೆ {when}ಗೆ ಆನ್ ಆಯ್ತು.

ನೀವೇ ಆದರೆ ಮತ್ತೆ ಸ್ವಾಗತ. ಹೊಸ ಕೆಲಸ ಹೊರಗೆ ಇದೆ, ಇವತ್ತು ಇನ್ನೂ ಚೆನ್ನಾಗಬಹುದು.

ನೀವಲ್ಲದಿದ್ದರೆ ಬಿಡಬೇಡಿ. {support}ಗೆ ಬರೆಯಿರಿ. ಖಾತೆಯನ್ನು ಸುರಕ್ಷಿತವಾಗಿಡಲು ಸಹಾಯ ಮಾಡ್ತೇವೆ. 🛡️

{voice}

{closer}

ಪ್ರೀತಿಯಿಂದ,
KaaamNow ತಂಡ ❤️'),
    ('login', 'kn', 'whatsapp', 'business', '👀 ತಂಡ ನಿಮ್ಮನ್ನು ಮಿಸ್ ಮಾಡಿತು!', '{greeting}
{hype}
ನಿಮ್ಮ {role} ಖಾತೆ {when}ಗೆ ಆನ್ ಆಯ್ತು.
ನೀವೇನಾ? ವರ್ಕರ್ ಮತ್ತು ಕೆಲಸ ಅಲ್ಲೇ ಕಾಯ್ತಿದೆ.
ನೀವಲ್ಲದಿದ್ದರೆ {support}ಗೆ ಬರೆಯಿರಿ. ಖಾತೆಯನ್ನು ಸುರಕ್ಷಿತವಾಗಿಡ್ತೇವೆ. 🛡️
{voice}
{closer}'),
    ('login', 'kn', 'email', 'business', '👀 {name}, ತಂಡ ನಿಮ್ಮನ್ನು ಮಿಸ್ ಮಾಡಿತು!', '{greeting}

{hype}

ನಿಮ್ಮ {role} ಖಾತೆ {when}ಗೆ ಆನ್ ಆಯ್ತು.

ನೀವೇ ಆದರೆ ಮತ್ತೆ ಸ್ವಾಗತ. ವರ್ಕರ್ ಮತ್ತು ನೀವು ಬಿಟ್ಟ ಕೆಲಸ ಅಲ್ಲೇ ಇದೆ.

ನೀವಲ್ಲದಿದ್ದರೆ ಬಿಡಬೇಡಿ. {support}ಗೆ ಬರೆಯಿರಿ. ಖಾತೆಯನ್ನು ಸುರಕ್ಷಿತವಾಗಿಡಲು ಸಹಾಯ ಮಾಡ್ತೇವೆ. 🛡️

{voice}

{closer}

ಪ್ರೀತಿಯಿಂದ,
KaaamNow ತಂಡ ❤️'),
    ('signup', 'kn', 'whatsapp', 'worker', '🎉 ನೀವು ಒಳಗೆ!', '{greeting}
{hype}
ನೀವು ಒಳಗೆ. {role} ಖಾತೆ LIVE. 🚀
ನಿಮಗೆ ಹೊಂದುವ ಕೆಲಸವನ್ನು ಒಂದು ನೋಟ ನೋಡಿ.
ಸಿಕ್ಕಿಬಿದ್ದರೆ {support}
{voice}
{closer}'),
    ('signup', 'kn', 'email', 'worker', '🎉 ಅಧಿಕೃತ {name}, ನೀವು ಒಳಗೆ!', '{greeting}

{hype}

ನೀವು KaaamNow ಕುಟುಂಬದಲ್ಲಿ {role} ಆಗಿ ಸೇರಿದ್ದೀರಿ.

ಖಾತೆ ಆನ್ ಆಗಿದೆ. ನೋಡಲು ಕೆಲಸ, ಹೊಸ ಜನ, ಮತ್ತು ಈ ದಿನವನ್ನು ನೆನಪಿಡುವ ಅವಕಾಶ ಇದೆ.

ಇನ್ನೂ ಯಾಕೆ ಕಾಯ್ತಿದ್ದೀರಿ? ಸುತ್ತ ನೋಡಿ. ಸಿಕ್ಕಿಬಿದ್ದರೆ {support}ಗೆ ಬರೆಯಿರಿ.

{voice}

{closer}

ಪ್ರೀತಿಯಿಂದ,
KaaamNow ತಂಡ ❤️'),
    ('signup', 'kn', 'whatsapp', 'business', '🎉 ಬಿಸಿನೆಸ್ ಒಳಗೆ ಬಂದಿದೆ!', '{greeting}
{hype}
{role} ಖಾತೆ LIVE. 🚀
ಕೆಲಸ ಸಿದ್ಧವಾದರೆ ವರ್ಕರ್ ಒಂದು ಟ್ಯಾಪ್ ದೂರ.
ಸಿಕ್ಕಿಬಿದ್ದರೆ {support}
{voice}
{closer}'),
    ('signup', 'kn', 'email', 'business', '🎉 {name}, ಬಿಸಿನೆಸ್ ಒಳಗೆ ಬಂದಿದೆ!', '{greeting}

{hype}

ನೀವು ಒಂದು {role} ಅನ್ನು KaaamNowಗೆ ತಂದಿದ್ದೀರಿ. ಅದು ದೊಡ್ಡ ಹೌದು.

ಇಲ್ಲಿಂದ ಕೆಲಸವನ್ನು ನಿಜವಾಗಿ ಮಾಡುವ ವರ್ಕರ್‌ಗಳನ್ನು ತಲುಪಬಹುದು, ಅವರ ಜೊತೆ ಕೆಲಸವನ್ನು ಮುಂದೆ ತಳ್ಳಬಹುದು.

ಸಿದ್ಧವಾದಾಗ ಕೆಲಸ ಹಾಕಿ. ಸಹಾಯ ಬೇಕಾದರೆ {support}.

{voice}

{closer}

ಪ್ರೀತಿಯಿಂದ,
KaaamNow ತಂಡ ❤️'),
    ('login', 'ml', 'whatsapp', 'worker', '👀 ആരാ വന്നത്!', '{greeting}
{hype}
നിങ്ങളുടെ {role} അക്കൗണ്ട് {when}-ന് ഓൺ ആയി.
നിങ്ങൾ തന്നെയാണോ? വരൂ, ജോലി നോക്കാം.
നിങ്ങൾ അല്ലെങ്കിൽ വിടരുത്. {support}-ന് എഴുതൂ. അക്കൗണ്ട് സുരക്ഷിതമാക്കാം. 🛡️
{voice}
{closer}'),
    ('login', 'ml', 'email', 'worker', '👀 {name}, ആരാ വന്നത്!', '{greeting}

{hype}

നിങ്ങളുടെ {role} അക്കൗണ്ട് {when}-ന് ഓൺ ആയി.

നിങ്ങൾ തന്നെയാണെങ്കിൽ വീണ്ടും സ്വാഗതം. പുതിയ ജോലി പുറത്തുണ്ട്, ഇന്നും നല്ല ദിവസമാകാം.

നിങ്ങൾ അല്ലെങ്കിൽ അത് വിടരുത്. {support}-ന് എഴുതൂ. അക്കൗണ്ട് സുരക്ഷിതമാക്കാൻ സഹായിക്കും. 🛡️

{voice}

{closer}

സ്നേഹത്തോടെ,
KaaamNow ടീം ❤️'),
    ('login', 'ml', 'whatsapp', 'business', '👀 ടീം നിങ്ങളെ മിസ് ചെയ്തു!', '{greeting}
{hype}
നിങ്ങളുടെ {role} അക്കൗണ്ട് {when}-ന് ഓൺ ആയി.
നിങ്ങൾ തന്നെയാണോ? വർക്കർമാരും ജോലികളും അവിടെ തന്നെ.
നിങ്ങൾ അല്ലെങ്കിൽ {support}-ന് എഴുതൂ. അക്കൗണ്ട് സുരക്ഷിതമാക്കാം. 🛡️
{voice}
{closer}'),
    ('login', 'ml', 'email', 'business', '👀 {name}, ടീം നിങ്ങളെ മിസ് ചെയ്തു!', '{greeting}

{hype}

നിങ്ങളുടെ {role} അക്കൗണ്ട് {when}-ന് ഓൺ ആയി.

നിങ്ങൾ തന്നെയാണെങ്കിൽ വീണ്ടും സ്വാഗതം. വർക്കർമാരും നിങ്ങൾ വിട്ട ജോലികളും അവിടെ തന്നെ.

നിങ്ങൾ അല്ലെങ്കിൽ അത് വിടരുത്. {support}-ന് എഴുതൂ. അക്കൗണ്ട് സുരക്ഷിതമാക്കാൻ സഹായിക്കും. 🛡️

{voice}

{closer}

സ്നേഹത്തോടെ,
KaaamNow ടീം ❤️'),
    ('signup', 'ml', 'whatsapp', 'worker', '🎉 നിങ്ങൾ അകത്ത്!', '{greeting}
{hype}
നിങ്ങൾ അകത്ത്. {role} അക്കൗണ്ട് LIVE. 🚀
നിങ്ങൾക്ക് ചേരുന്ന ജോലി ഒന്ന് നോക്കൂ.
കുഴച്ചാൽ {support}
{voice}
{closer}'),
    ('signup', 'ml', 'email', 'worker', '🎉 ഔദ്യോഗികം {name}, നിങ്ങൾ അകത്ത്!', '{greeting}

{hype}

നിങ്ങൾ KaaamNow കുടുംബത്തിൽ {role} ആയി ചേർന്നു.

അക്കൗണ്ട് ഓൺ ആണ്. നോക്കാൻ ജോലി, പുതിയ ആളുകൾ, ഈ ദിവസം ഓർമ്മയിൽ വെക്കാൻ അവസരവും ഉണ്ട്.

ഇനിയും എന്തിന് കാത്തിരിക്കുന്നു? ചുറ്റും നോക്കൂ. കുഴച്ചാൽ {support}-ന് എഴുതൂ.

{voice}

{closer}

സ്നേഹത്തോടെ,
KaaamNow ടീം ❤️'),
    ('signup', 'ml', 'whatsapp', 'business', '🎉 ബിസിനസ് അകത്തെത്തി!', '{greeting}
{hype}
{role} അക്കൗണ്ട് LIVE. 🚀
ജോലി തയ്യാറായാൽ വർക്കർ ഒരു ടാപ് അകലെ.
കുഴച്ചാൽ {support}
{voice}
{closer}'),
    ('signup', 'ml', 'email', 'business', '🎉 {name}, ബിസിനസ് അകത്തെത്തി!', '{greeting}

{hype}

നിങ്ങൾ ഒരു {role}-നെ KaaamNow-യിലേക്ക് കൊണ്ടുവന്നു. അത് വലിയ ഉവ്വ്.

ഇവിടെ നിന്ന് ജോലി ശരിക്കും ചെയ്യുന്ന വർക്കർമാരെ എത്താം, അവരോടൊപ്പം ജോലി മുന്നോട്ട് കൊണ്ടുപോകാം.

തയ്യാറായാൽ ജോലി ഇടൂ. സഹായം വേണമെങ്കിൽ {support}.

{voice}

{closer}

സ്നേഹത്തോടെ,
KaaamNow ടീം ❤️'),
    ('login', 'mr', 'whatsapp', 'worker', '👀 कोण आलंय!', '{greeting}
{hype}
तुझा {role} खाता {when} ला चालू झाला.
तूच आहेस? चल, काम बघूया.
तू नसशील तर सोडू नकोस. {support} ला लिही. खाते सुरक्षित करू. 🛡️
{voice}
{closer}'),
    ('login', 'mr', 'email', 'worker', '👀 {name}, कोण आलंय!', '{greeting}

{hype}

तुझा {role} खाता {when} ला चालू झाला.

तूच असशील तर परत स्वागत. नवं काम बाहेर आहे, आणि आज अजून छान होऊ शकतो.

तू नसशील तर दुर्लक्ष करू नकोस. {support} ला लिही. खाते सुरक्षित करायला मदत करू. 🛡️

{voice}

{closer}

प्रेमाने,
टीम KaaamNow ❤️'),
    ('login', 'mr', 'whatsapp', 'business', '👀 टीम तुझी आठवण करत होती!', '{greeting}
{hype}
तुझा {role} खाता {when} ला चालू झाला.
तूच आहेस? वर्कर आणि काम तिथेच वाट पाहत आहेत.
तू नसशील तर {support} ला लिही. खाते सुरक्षित करू. 🛡️
{voice}
{closer}'),
    ('login', 'mr', 'email', 'business', '👀 {name}, टीम तुझी आठवण करत होती!', '{greeting}

{hype}

तुझा {role} खाता {when} ला चालू झाला.

तूच असशील तर परत स्वागत. वर्कर आणि तू सोडलेलं काम तिथेच आहे.

तू नसशील तर दुर्लक्ष करू नकोस. {support} ला लिही. खाते सुरक्षित करायला मदत करू. 🛡️

{voice}

{closer}

प्रेमाने,
टीम KaaamNow ❤️'),
    ('signup', 'mr', 'whatsapp', 'worker', '🎉 तू आत आहेस!', '{greeting}
{hype}
तू आत आहेस. {role} खाता LIVE आहे. 🚀
तुझ्या लायकीचं काम डोकावून बघ.
अडकशील तर {support}
{voice}
{closer}'),
    ('signup', 'mr', 'email', 'worker', '🎉 अधिकृत {name}, तू आत आहेस!', '{greeting}

{hype}

तू KaaamNow परिवारात {role} म्हणून सामील झाला आहेस.

खाता चालू आहे. बघायला काम, नवीन लोक, आणि दिवस लक्षात ठेवण्याची संधी आहे.

अजून कशाची वाट बघतोय? इकडे तिकडे बघ. अडकशील तर {support} ला लिही.

{voice}

{closer}

प्रेमाने,
टीम KaaamNow ❤️'),
    ('signup', 'mr', 'whatsapp', 'business', '🎉 बिझनेस आत आला!', '{greeting}
{hype}
{role} खाता LIVE आहे. 🚀
काम तयार असेल तर वर्कर एक टॅप दूर आहे.
अडकशील तर {support}
{voice}
{closer}'),
    ('signup', 'mr', 'email', 'business', '🎉 {name}, बिझनेस आत आला!', '{greeting}

{hype}

तू एक {role} KaaamNow वर आणला आहेस. हे मोठं होय आहे.

इथून काम खरंच करणाऱ्या वर्करपर्यंत पोहोचू शकतोस, आणि त्यांच्यासोबत काम पुढे नेऊ शकतोस.

तयार असशील तर काम टाक. हात हवा असेल तर {support}.

{voice}

{closer}

प्रेमाने,
टीम KaaamNow ❤️'),
    ('login', 'bn', 'whatsapp', 'worker', '👀 কে এসেছে!', '{greeting}
{hype}
তোমার {role} অ্যাকাউন্ট {when}-এ জ্বলে উঠেছে।
তুমিই? চলো, কাজ খুঁজি।
তুমি না হলে ছেড়ে দিয়ো না। {support}-কে লেখো। অ্যাকাউন্ট সুরক্ষিত করব। 🛡️
{voice}
{closer}'),
    ('login', 'bn', 'email', 'worker', '👀 {name}, কে এসেছে!', '{greeting}

{hype}

তোমার {role} অ্যাকাউন্ট {when}-এ জ্বলে উঠেছে।

তুমিই হলে আবার স্বাগত। নতুন কাজ বাইরে আছে, আজও দারুণ হতে পারে।

তুমি না হলে উপেক্ষা কোরো না। {support}-কে লেখো। অ্যাকাউন্ট সুরক্ষিত করতে সাহায্য করব। 🛡️

{voice}

{closer}

ভালোবেসে,
টিম KaaamNow ❤️'),
    ('login', 'bn', 'whatsapp', 'business', '👀 টিম তোমাকে মিস করছিল!', '{greeting}
{hype}
তোমার {role} অ্যাকাউন্ট {when}-এ জ্বলে উঠেছে।
তুমিই? তোমার ওয়ার্কার আর কাজ সেখানেই অপেক্ষা করছে।
তুমি না হলে {support}-কে লেখো। অ্যাকাউন্ট সুরক্ষিত করব। 🛡️
{voice}
{closer}'),
    ('login', 'bn', 'email', 'business', '👀 {name}, টিম তোমাকে মিস করছিল!', '{greeting}

{hype}

তোমার {role} অ্যাকাউন্ট {when}-এ জ্বলে উঠেছে।

তুমিই হলে আবার স্বাগত। ওয়ার্কার আর যে কাজ রেখে গিয়েছিলে, সেখানেই আছে।

তুমি না হলে উপেক্ষা কোরো না। {support}-কে লেখো। অ্যাকাউন্ট সুরক্ষিত করতে সাহায্য করব। 🛡️

{voice}

{closer}

ভালোবেসে,
টিম KaaamNow ❤️'),
    ('signup', 'bn', 'whatsapp', 'worker', '🎉 তুমি ভেতরে!', '{greeting}
{hype}
তুমি ভেতরে। {role} অ্যাকাউন্ট LIVE। 🚀
নিজের মতো কাজটা উঁকি মেরে দেখো।
আটকালে {support}
{voice}
{closer}'),
    ('signup', 'bn', 'email', 'worker', '🎉 অফিসিয়াল {name}, তুমি ভেতরে!', '{greeting}

{hype}

তুমি KaaamNow পরিবারে {role} হয়ে ঢুকেছ।

অ্যাকাউন্ট চালু। দেখার কাজ, নতুন মানুষ, আর দিনটাকে মনে রাখার সুযোগ আছে।

আর কীসের অপেক্ষা? চারপাশ দেখো। আটকালে {support}-কে লেখো।

{voice}

{closer}

ভালোবেসে,
টিম KaaamNow ❤️'),
    ('signup', 'bn', 'whatsapp', 'business', '🎉 বিজনেস ভেতরে এসেছে!', '{greeting}
{hype}
{role} অ্যাকাউন্ট LIVE। 🚀
কাজ তৈরি হলে ওয়ার্কার এক ট্যাপ দূরে।
আটকালে {support}
{voice}
{closer}'),
    ('signup', 'bn', 'email', 'business', '🎉 {name}, বিজনেস ভেতরে এসেছে!', '{greeting}

{hype}

তুমি একটা {role} KaaamNow-তে নিয়ে এসেছ। এটা বড় হ্যাঁ।

এখান থেকে যারা সত্যি কাজ করতে পারে, সেই ওয়ার্কারের কাছে পৌঁছাতে পারবে, আর তাদের সঙ্গে কাজ এগিয়ে নিতে পারবে।

তৈরি হলে কাজ দাও। হাত লাগলে {support}।

{voice}

{closer}

ভালোবেসে,
টিম KaaamNow ❤️'),
    ('login', 'gu', 'whatsapp', 'worker', '👀 કોણ આવ્યું!', '{greeting}
{hype}
તમારું {role} ખાતું {when} એ ચાલુ થયું.
તમે જ છો? આવો, કામ જોઈએ.
તમે ન હો તો છોડશો નહીં. {support} ને લખો. ખાતું સુરક્ષિત કરીશું. 🛡️
{voice}
{closer}'),
    ('login', 'gu', 'email', 'worker', '👀 {name}, કોણ આવ્યું!', '{greeting}

{hype}

તમારું {role} ખાતું {when} એ ચાલુ થયું.

તમે જ હો તો પાછા સ્વાગત. નવું કામ બહાર છે, અને આજે હજુ સરસ થઈ શકે.

તમે ન હો તો અવગણશો નહીં. {support} ને લખો. ખાતું સુરક્ષિત કરવામાં મદદ કરીશું. 🛡️

{voice}

{closer}

પ્રેમથી,
ટીમ KaaamNow ❤️'),
    ('login', 'gu', 'whatsapp', 'business', '👀 ટીમ તમને યાદ કરતી હતી!', '{greeting}
{hype}
તમારું {role} ખાતું {when} એ ચાલુ થયું.
તમે જ છો? વર્કર અને કામ ત્યાં જ રાહ જુએ છે.
તમે ન હો તો {support} ને લખો. ખાતું સુરક્ષિત કરીશું. 🛡️
{voice}
{closer}'),
    ('login', 'gu', 'email', 'business', '👀 {name}, ટીમ તમને યાદ કરતી હતી!', '{greeting}

{hype}

તમારું {role} ખાતું {when} એ ચાલુ થયું.

તમે જ હો તો પાછા સ્વાગત. વર્કર અને તમે મૂકેલું કામ ત્યાં જ છે.

તમે ન હો તો અવગણશો નહીં. {support} ને લખો. ખાતું સુરક્ષિત કરવામાં મદદ કરીશું. 🛡️

{voice}

{closer}

પ્રેમથી,
ટીમ KaaamNow ❤️'),
    ('signup', 'gu', 'whatsapp', 'worker', '🎉 તમે અંદર છો!', '{greeting}
{hype}
તમે અંદર છો. {role} ખાતું LIVE છે. 🚀
તમને અનુકૂળ કામ ડોકિયું કરીને જુઓ.
અટકો તો {support}
{voice}
{closer}'),
    ('signup', 'gu', 'email', 'worker', '🎉 ઓફિશિયલ {name}, તમે અંદર છો!', '{greeting}

{hype}

તમે KaaamNow પરિવારમાં {role} તરીકે જોડાયા છો.

ખાતું ચાલુ છે. જોવા કામ, નવા લોકો, અને દિવસને યાદ રાખવાની તક છે.

હજી શાની રાહ જુઓ છો? આસપાસ જુઓ. અટકો તો {support} ને લખો.

{voice}

{closer}

પ્રેમથી,
ટીમ KaaamNow ❤️'),
    ('signup', 'gu', 'whatsapp', 'business', '🎉 બિઝનેસ અંદર આવ્યો!', '{greeting}
{hype}
{role} ખાતું LIVE છે. 🚀
કામ તૈયાર હોય તો વર્કર એક ટેપ દૂર છે.
અટકો તો {support}
{voice}
{closer}'),
    ('signup', 'gu', 'email', 'business', '🎉 {name}, બિઝનેસ અંદર આવ્યો!', '{greeting}

{hype}

તમે એક {role} KaaamNow પર લાવ્યા છો. એ મોટો હા છે.

અહીંથી કામ ખરેખર કરી શકે તેવા વર્કર સુધી પહોંચી શકો, અને તેમની સાથે કામ આગળ વધારી શકો.

તૈયાર હો ત્યારે કામ મૂકો. હાથ જોઈએ તો {support}.

{voice}

{closer}

પ્રેમથી,
ટીમ KaaamNow ❤️'),
    ('login', 'pa', 'whatsapp', 'worker', '👀 ਕੌਣ ਆਇਆ!', '{greeting}
{hype}
ਤੁਹਾਡਾ {role} ਖਾਤਾ {when} ਤੇ ਜਗ ਪਿਆ।
ਤੁਸੀਂ ਹੀ ਸੀ? ਆਓ, ਕੰਮ ਲੱਭੀਏ।
ਤੁਸੀਂ ਨਹੀਂ ਸੀ ਤਾਂ ਛੱਡਣਾ ਨਾ। {support} ਨੂੰ ਲਿਖੋ। ਖਾਤਾ ਸੁਰੱਖਿਅਤ ਕਰਾਂਗੇ। 🛡️
{voice}
{closer}'),
    ('login', 'pa', 'email', 'worker', '👀 {name}, ਕੌਣ ਆਇਆ!', '{greeting}

{hype}

ਤੁਹਾਡਾ {role} ਖਾਤਾ {when} ਤੇ ਜਗ ਪਿਆ।

ਜੇ ਤੁਸੀਂ ਹੀ ਸੀ ਤਾਂ ਮੁੜ ਜੀ ਆਇਆਂ ਨੂੰ। ਨਵਾਂ ਕੰਮ ਬਾਹਰ ਹੈ, ਅੱਜ ਹਾਲੇ ਵੀ ਵਧੀਆ ਹੋ ਸਕਦਾ ਹੈ।

ਜੇ ਤੁਸੀਂ ਨਹੀਂ ਸੀ ਤਾਂ ਅਣਡਿੱਠਾ ਨਾ ਕਰੋ। {support} ਨੂੰ ਲਿਖੋ। ਖਾਤਾ ਸੁਰੱਖਿਅਤ ਕਰਨ ਵਿੱਚ ਮਦਦ ਕਰਾਂਗੇ। 🛡️

{voice}

{closer}

ਪਿਆਰ ਸਹਿਤ,
ਟੀਮ KaaamNow ❤️'),
    ('login', 'pa', 'whatsapp', 'business', '👀 ਟੀਮ ਤੁਹਾਨੂੰ ਯਾਦ ਕਰ ਰਹੀ ਸੀ!', '{greeting}
{hype}
ਤੁਹਾਡਾ {role} ਖਾਤਾ {when} ਤੇ ਜਗ ਪਿਆ।
ਤੁਸੀਂ ਹੀ ਸੀ? ਵਰਕਰ ਅਤੇ ਕੰਮ ਉੱਥੇ ਹੀ ਉਡੀਕ ਰਹੇ ਹਨ।
ਤੁਸੀਂ ਨਹੀਂ ਸੀ ਤਾਂ {support} ਨੂੰ ਲਿਖੋ। ਖਾਤਾ ਸੁਰੱਖਿਅਤ ਕਰਾਂਗੇ। 🛡️
{voice}
{closer}'),
    ('login', 'pa', 'email', 'business', '👀 {name}, ਟੀਮ ਤੁਹਾਨੂੰ ਯਾਦ ਕਰ ਰਹੀ ਸੀ!', '{greeting}

{hype}

ਤੁਹਾਡਾ {role} ਖਾਤਾ {when} ਤੇ ਜਗ ਪਿਆ।

ਜੇ ਤੁਸੀਂ ਹੀ ਸੀ ਤਾਂ ਮੁੜ ਜੀ ਆਇਆਂ ਨੂੰ। ਵਰਕਰ ਅਤੇ ਜੋ ਕੰਮ ਛੱਡਿਆ ਸੀ, ਉੱਥੇ ਹੀ ਹੈ।

ਜੇ ਤੁਸੀਂ ਨਹੀਂ ਸੀ ਤਾਂ ਅਣਡਿੱਠਾ ਨਾ ਕਰੋ। {support} ਨੂੰ ਲਿਖੋ। ਖਾਤਾ ਸੁਰੱਖਿਅਤ ਕਰਨ ਵਿੱਚ ਮਦਦ ਕਰਾਂਗੇ। 🛡️

{voice}

{closer}

ਪਿਆਰ ਸਹਿਤ,
ਟੀਮ KaaamNow ❤️'),
    ('signup', 'pa', 'whatsapp', 'worker', '🎉 ਤੁਸੀਂ ਅੰਦਰ ਹੋ!', '{greeting}
{hype}
ਤੁਸੀਂ ਅੰਦਰ ਹੋ। {role} ਖਾਤਾ LIVE ਹੈ। 🚀
ਆਪਣੇ ਵਰਗਾ ਕੰਮ ਝਾਤੀ ਮਾਰ ਕੇ ਵੇਖੋ।
ਫਸੋ ਤਾਂ {support}
{voice}
{closer}'),
    ('signup', 'pa', 'email', 'worker', '🎉 ਅਧਿਕਾਰਤ {name}, ਤੁਸੀਂ ਅੰਦਰ ਹੋ!', '{greeting}

{hype}

ਤੁਸੀਂ KaaamNow ਪਰਿਵਾਰ ਵਿੱਚ {role} ਬਣ ਕੇ ਆਏ ਹੋ।

ਖਾਤਾ ਚਾਲੂ ਹੈ। ਵੇਖਣ ਲਈ ਕੰਮ, ਨਵੇਂ ਲੋਕ, ਅਤੇ ਦਿਨ ਨੂੰ ਯਾਦ ਰੱਖਣ ਦਾ ਮੌਕਾ ਹੈ।

ਹਜੇ ਕਿਸ ਦੀ ਉਡੀਕ? ਆਲੇ-ਦੁਆਲੇ ਵੇਖੋ। ਫਸੋ ਤਾਂ {support} ਨੂੰ ਲਿਖੋ।

{voice}

{closer}

ਪਿਆਰ ਸਹਿਤ,
ਟੀਮ KaaamNow ❤️'),
    ('signup', 'pa', 'whatsapp', 'business', '🎉 ਬਿਜ਼ਨਸ ਅੰਦਰ ਆ ਗਿਆ!', '{greeting}
{hype}
{role} ਖਾਤਾ LIVE ਹੈ। 🚀
ਕੰਮ ਤਿਆਰ ਹੋਵੇ ਤਾਂ ਵਰਕਰ ਇੱਕ ਟੈਪ ਦੂਰ ਹੈ।
ਫਸੋ ਤਾਂ {support}
{voice}
{closer}'),
    ('signup', 'pa', 'email', 'business', '🎉 {name}, ਬਿਜ਼ਨਸ ਅੰਦਰ ਆ ਗਿਆ!', '{greeting}

{hype}

ਤੁਸੀਂ ਇੱਕ {role} KaaamNow ਤੇ ਲਿਆਏ ਹੋ। ਇਹ ਵੱਡਾ ਹਾਂ ਹੈ।

ਇੱਥੋਂ ਉਹਨਾਂ ਵਰਕਰ ਤੱਕ ਪਹੁੰਚ ਸਕਦੇ ਹੋ ਜੋ ਕੰਮ ਸੱਚਮੁੱਚ ਕਰ ਸਕਦੇ ਹਨ, ਅਤੇ ਉਹਨਾਂ ਨਾਲ ਕੰਮ ਅੱਗੇ ਵਧਾ ਸਕਦੇ ਹੋ।

ਤਿਆਰ ਹੋਵੋ ਤਾਂ ਕੰਮ ਪਾਓ। ਹੱਥ ਚਾਹੀਦਾ ਹੋਵੇ ਤਾਂ {support}।

{voice}

{closer}

ਪਿਆਰ ਸਹਿਤ,
ਟੀਮ KaaamNow ❤️'),
    ('login', 'or', 'whatsapp', 'worker', '👀 କିଏ ଆସିଛି!', '{greeting}
{hype}
ତୁମର {role} ଖାତା {when}ରେ ଜଳିଗଲା।
ତୁମେ ହେଲେ? ଆସ, କାମ ଖୋଜିବା।
ତୁମେ ନୁହଁ କହିଲେ ଛାଡ଼ିବ ନାହିଁ। {support}କୁ ଲେଖ। ଖାତା ସୁରକ୍ଷିତ କରିବୁ। 🛡️
{voice}
{closer}'),
    ('login', 'or', 'email', 'worker', '👀 {name}, କିଏ ଆସିଛି!', '{greeting}

{hype}

ତୁମର {role} ଖାତା {when}ରେ ଜଳିଗଲା।

ତୁମେ ହେଲେ ପୁଣି ସ୍ୱାଗତ। ନୂଆ କାମ ବାହାରେ ଅଛି, ଆଜି ଏବେ ବି ଭଲ ହୋଇପାରେ।

ତୁମେ ନୁହଁ କହିଲେ ଅଣଦେଖା କର ନାହିଁ। {support}କୁ ଲେଖ। ଖାତା ସୁରକ୍ଷିତ କରିବାରେ ସାହାଯ୍ୟ କରିବୁ। 🛡️

{voice}

{closer}

ଭଲପାଇ,
ଟିମ KaaamNow ❤️'),
    ('login', 'or', 'whatsapp', 'business', '👀 ଟିମ୍ ତୁମକୁ ମନେ କରୁଥିଲା!', '{greeting}
{hype}
ତୁମର {role} ଖାତା {when}ରେ ଜଳିଗଲା।
ତୁମେ ହେଲେ? ୱର୍କର ଓ କାମ ସେଠି ଅପେକ୍ଷା କରୁଛନ୍ତି।
ତୁମେ ନୁହଁ କହିଲେ {support}କୁ ଲେଖ। ଖାତା ସୁରକ୍ଷିତ କରିବୁ। 🛡️
{voice}
{closer}'),
    ('login', 'or', 'email', 'business', '👀 {name}, ଟିମ୍ ତୁମକୁ ମନେ କରୁଥିଲା!', '{greeting}

{hype}

ତୁମର {role} ଖାତା {when}ରେ ଜଳିଗଲା।

ତୁମେ ହେଲେ ପୁଣି ସ୍ୱାଗତ। ୱର୍କର ଓ ଯେଉଁ କାମ ଛାଡ଼ିଥିଲ, ସେଠି ଅଛି।

ତୁମେ ନୁହଁ କହିଲେ ଅଣଦେଖା କର ନାହିଁ। {support}କୁ ଲେଖ। ଖାତା ସୁରକ୍ଷିତ କରିବାରେ ସାହାଯ୍ୟ କରିବୁ। 🛡️

{voice}

{closer}

ଭଲପାଇ,
ଟିମ KaaamNow ❤️'),
    ('signup', 'or', 'whatsapp', 'worker', '🎉 ତୁମେ ଭିତରେ!', '{greeting}
{hype}
ତୁମେ ଭିତରେ। {role} ଖାତା LIVE। 🚀
ନିଜ ପାଇଁ କାମ ଉଁକି ମାରି ଦେଖ।
ଅଟକିଲେ {support}
{voice}
{closer}'),
    ('signup', 'or', 'email', 'worker', '🎉 ଅଫିସିଆଲ {name}, ତୁମେ ଭିତରେ!', '{greeting}

{hype}

ତୁମେ KaaamNow ପରିବାରରେ {role} ହୋଇ ଯୋଗ ଦେଲ।

ଖାତା ଚାଲୁ। ଦେଖିବାକୁ କାମ, ନୂଆ ଲୋକ, ଆଉ ଦିନକୁ ମନେ ରଖିବାର ସୁଯୋଗ ଅଛି।

ଆଉ କଣ ଅପେକ୍ଷା? ଚାରିପଟ ଦେଖ। ଅଟକିଲେ {support}କୁ ଲେଖ।

{voice}

{closer}

ଭଲପାଇ,
ଟିମ KaaamNow ❤️'),
    ('signup', 'or', 'whatsapp', 'business', '🎉 ବିଜନେସ ଭିତରକୁ ଆସିଛି!', '{greeting}
{hype}
{role} ଖାତା LIVE। 🚀
କାମ ତିଆରି ହେଲେ ୱର୍କର ଗୋଟିଏ ଟ୍ୟାପ୍ ଦୂର।
ଅଟକିଲେ {support}
{voice}
{closer}'),
    ('signup', 'or', 'email', 'business', '🎉 {name}, ବିଜନେସ ଭିତରକୁ ଆସିଛି!', '{greeting}

{hype}

ତୁମେ ଗୋଟିଏ {role} KaaamNowକୁ ଆଣିଛ। ଏହା ବଡ଼ ହଁ।

ଏଠାରୁ ଯେଉଁମାନେ କାମ ସତରେ କରିପାରିବେ, ସେହି ୱର୍କର ପାଖକୁ ଯାଇପାରିବ, ଆଉ ସେମାନଙ୍କ ସହ କାମ ଆଗେଇ ପାରିବ।

ତିଆରି ହେଲେ କାମ ଦିଅ। ହାତ ଲାଗିଲେ {support}।

{voice}

{closer}

ଭଲପାଇ,
ଟିମ KaaamNow ❤️'),
    ('login', 'ur', 'whatsapp', 'worker', '👀 کون آ گیا!', '{greeting}
{hype}
تمہارا {role} اکاؤنٹ {when} پر جاگ اٹھا۔
تم ہی تھے؟ آؤ، کوئی کام ڈھونڈتے ہیں۔
تم نہیں تھے تو نظرانداز نہ کرو۔ {support} کو لکھو، اکاؤنٹ محفوظ کریں گے۔ 🛡️
{voice}
{closer}'),
    ('login', 'ur', 'email', 'worker', '👀 {name}، کون آ گیا!', '{greeting}

{hype}

تمہارا {role} اکاؤنٹ {when} پر جاگ اٹھا۔

اگر تم ہی تھے تو واپسی مبارک۔ نیا کام باہر موجود ہے، اور آج اب بھی شاندار ہو سکتا ہے۔

اگر تم نہیں تھے تو اسے نظرانداز نہ کرو۔ {support} کو لکھو۔ اکاؤنٹ محفوظ کرنے میں مدد کریں گے۔ 🛡️

{voice}

{closer}

پیار کے ساتھ,
ٹیم KaaamNow ❤️'),
    ('login', 'ur', 'whatsapp', 'business', '👀 ٹیم تمہیں یاد کر رہی تھی!', '{greeting}
{hype}
تمہارا {role} اکاؤنٹ {when} پر جاگ اٹھا۔
تم ہی تھے؟ ورکر اور کام وہیں انتظار کر رہے ہیں۔
تم نہیں تھے تو {support} کو لکھو۔ اکاؤنٹ محفوظ کریں گے۔ 🛡️
{voice}
{closer}'),
    ('login', 'ur', 'email', 'business', '👀 {name}، ٹیم تمہیں یاد کر رہی تھی!', '{greeting}

{hype}

تمہارا {role} اکاؤنٹ {when} پر جاگ اٹھا۔

اگر تم ہی تھے تو واپسی مبارک۔ ورکر اور جو کام چھوڑا تھا، وہیں کھڑا ہے۔

اگر تم نہیں تھے تو اسے نظرانداز نہ کرو۔ {support} کو لکھو۔ اکاؤنٹ محفوظ کرنے میں مدد کریں گے۔ 🛡️

{voice}

{closer}

پیار کے ساتھ,
ٹیم KaaamNow ❤️'),
    ('signup', 'ur', 'whatsapp', 'worker', '🎉 تم اندر ہو!', '{greeting}
{hype}
تم اندر ہو۔ {role} اکاؤنٹ LIVE ہے۔ 🚀
اپنے لائق کام پر ایک نظر ڈالو۔
اٹکو تو {support}
{voice}
{closer}'),
    ('signup', 'ur', 'email', 'worker', '🎉 باضابطہ {name}، تم اندر ہو!', '{greeting}

{hype}

تم KaaamNow خاندان میں {role} بن کر آ گئے ہو۔

اکاؤنٹ چل رہا ہے۔ دیکھنے کو کام، نئے لوگ، اور دن کو یادگار بنانے کا موقع ہے۔

ابھی کس بات کا انتظار؟ ادھر ادھر دیکھو۔ اٹکو تو {support} کو لکھ دو۔

{voice}

{closer}

پیار کے ساتھ,
ٹیم KaaamNow ❤️'),
    ('signup', 'ur', 'whatsapp', 'business', '🎉 بزنس اندر آ گیا!', '{greeting}
{hype}
{role} اکاؤنٹ LIVE ہے۔ 🚀
کام تیار ہو تو ورکر ایک ٹیپ دور ہے۔
اٹکو تو {support}
{voice}
{closer}'),
    ('signup', 'ur', 'email', 'business', '🎉 {name}، بزنس اندر آ گیا!', '{greeting}

{hype}

تم ایک {role} KaaamNow پر لے آئے۔ یہ بڑا ہاں ہے۔

یہاں سے ان ورکر تک پہنچ سکتے ہو جو کام سچ میں کر سکتے ہیں، اور ان کے ساتھ کام آگے بڑھا سکتے ہو۔

تیار ہو تو کام ڈالو۔ ہاتھ چاہیے تو {support}۔

{voice}

{closer}

پیار کے ساتھ,
ٹیم KaaamNow ❤️'),
    ('login', 'en', 'whatsapp', 'worker', 'You''re back', '{greeting}
Your {role} account opened at {when}.
If that was you, welcome back. {voice}
If it wasn''t you, contact {support} so we can secure it. 🔐'),
    ('login', 'en', 'email', 'worker', 'You''re back on KaaamNow', '{greeting}

Your {role} account was opened at {when}.

If that was you, welcome back. The work around you is still there when you want it. {voice}

If you don''t recognise this sign-in, write to {support} and we''ll help you secure the account. Your security matters to us.'),
    ('login', 'en', 'whatsapp', 'business', 'You''re back', '{greeting}
Your {role} account opened at {when}.
If that was you, welcome back. {voice}
If it wasn''t you, contact {support} so we can secure it. 🔐'),
    ('login', 'en', 'email', 'business', 'You''re back on KaaamNow', '{greeting}

Your {role} account was opened at {when}.

If that was you, welcome back. Your workers and jobs are right where you left them. {voice}

If you don''t recognise this sign-in, write to {support} and we''ll help you secure the account. Your security matters to us.'),
    ('signup', 'en', 'whatsapp', 'worker', 'Welcome to KaaamNow', '{greeting}
You''re in. Your {role} account is live. 🚀
Look around and pick up work that suits you. {voice}
Need us? {support}'),
    ('signup', 'en', 'email', 'worker', 'Welcome to KaaamNow, {name}', '{greeting}

You''ve joined KaaamNow as a {role}. This is your place to find work that fits you, not a pile of random tasks.

Look around, take a job when it feels right, and keep going. {voice}

We''re the KaaamNow team. If you get stuck, write to {support}.'),
    ('signup', 'en', 'whatsapp', 'business', 'Welcome to KaaamNow', '{greeting}
Your {role} account is live. 🚀
You can now reach workers when the work is ready. {voice}
Need us? {support}'),
    ('signup', 'en', 'email', 'business', 'Welcome to KaaamNow, {name}', '{greeting}

You''ve joined KaaamNow as a {role}. From here you can find people who can actually do the work, and keep the job moving with them.

Post the work when you''re ready. We''ll help you reach the right workers. {voice}

We''re the KaaamNow team. If you get stuck, write to {support}.'),
    ('order_complete', 'en', 'whatsapp', 'worker', 'You finished the job', '{greeting}
{job} is done. 💪
Thank you for seeing it through. That effort matters. {voice}
Anything off? {support}'),
    ('order_complete', 'en', 'email', 'worker', 'You finished {job}', '{greeting}

{job} is complete. That''s real work, and it counts.

Thank you for showing up and finishing it. Keep going. The next one can be yours too. {voice}

If something about this job looks wrong, tell {support}. We''re the KaaamNow team.'),
    ('order_complete', 'en', 'whatsapp', 'business', 'The job is complete', '{greeting}
{job} is marked complete. ✅
Thanks for running it well with your worker. {voice}
Anything off? {support}'),
    ('order_complete', 'en', 'email', 'business', '{job} is complete', '{greeting}

{job} is complete. The work you set in motion has been finished.

Thank you for coordinating it well. A clear job and a finished one both matter. {voice}

If something about this completion looks wrong, tell {support}. We''re the KaaamNow team.'),
    ('login', 'hi', 'whatsapp', 'worker', 'वापस आ गए', '{greeting}
तुम्हारा {role} अकाउंट {when} पर खुला।
अगर तुम थे, तो वापसी मुबारक। {voice}
अगर तुम नहीं थे, तो {support} को लिखो ताकि हम अकाउंट सुरक्षित कर सकें। 🔐'),
    ('login', 'hi', 'email', 'worker', 'KaaamNow पर वापस आ गए', '{greeting}

तुम्हारा {role} अकाउंट {when} पर खुला।

अगर यह तुम थे, तो स्वागत है। काम यहीं तुम्हारा इंतज़ार कर रहा है। {voice}

अगर यह लॉगिन तुम्हें पता नहीं, तो {support} पर लिखो। हम अकाउंट सुरक्षित करने में मदद करेंगे। तुम्हारी सुरक्षा हमारे लिए ज़रूरी है।'),
    ('login', 'hi', 'whatsapp', 'business', 'वापस आ गए', '{greeting}
तुम्हारा {role} अकाउंट {when} पर खुला।
अगर तुम थे, तो वापसी मुबारक। {voice}
अगर तुम नहीं थे, तो {support} को लिखो ताकि हम अकाउंट सुरक्षित कर सकें। 🔐'),
    ('login', 'hi', 'email', 'business', 'KaaamNow पर वापस आ गए', '{greeting}

तुम्हारा {role} अकाउंट {when} पर खुला।

अगर यह तुम थे, तो स्वागत है। तुम्हारे वर्कर और काम वहीं हैं जहाँ तुमने छोड़ा था। {voice}

अगर यह लॉगिन तुम्हें पता नहीं, तो {support} पर लिखो। हम अकाउंट सुरक्षित करने में मदद करेंगे। तुम्हारी सुरक्षा हमारे लिए ज़रूरी है।'),
    ('signup', 'hi', 'whatsapp', 'worker', 'KaaamNow में स्वागत', '{greeting}
तुम आ गए। तुम्हारा {role} अकाउंट चालू है। 🚀
अपने लायक काम देखो और जब मन हो उठा लो। {voice}
अटकोगे तो {support}'),
    ('signup', 'hi', 'email', 'worker', 'स्वागत है {name}, KaaamNow में', '{greeting}

तुम KaaamNow पर {role} बनकर जुड़े हो। यहाँ अपना काम चुन सकते हो, कोई बेतरतीब लिस्ट नहीं।

इधर-उधर देखो, जो काम सही लगे उसे उठाओ, और आगे बढ़ते रहो। {voice}

हम KaaamNow की टीम हैं। अटक जाओ तो {support} पर लिख देना।'),
    ('signup', 'hi', 'whatsapp', 'business', 'KaaamNow में स्वागत', '{greeting}
तुम्हारा {role} अकाउंट चालू है। 🚀
अब काम तैयार हो तो वर्कर तक पहुँच सकते हो। {voice}
अटकोगे तो {support}'),
    ('signup', 'hi', 'email', 'business', 'स्वागत है {name}, KaaamNow में', '{greeting}

तुम KaaamNow पर {role} बनकर जुड़े हो। यहाँ से उन लोगों तक पहुँच सकते हो जो काम सच में कर सकते हैं।

जब तैयार हो, काम डालो। सही वर्कर तक पहुँचाने में हम साथ हैं। {voice}

हम KaaamNow की टीम हैं। अटक जाओ तो {support} पर लिख देना।'),
    ('order_complete', 'hi', 'whatsapp', 'worker', 'काम पूरा हुआ', '{greeting}
{job} पूरा हो गया। 💪
इसे निभाने के लिए शुक्रिया। यह मेहनत मायने रखती है। {voice}
कुछ गड़बड़ लगे तो {support}'),
    ('order_complete', 'hi', 'email', 'worker', '{job} तुमने पूरा किया', '{greeting}

{job} पूरा हो गया। यह असली काम है, और यह गिना जाता है।

आने और खत्म करने के लिए शुक्रिया। आगे भी ऐसे ही चलते रहो। {voice}

इस काम में कुछ गलत लगे तो {support} को बताना। हम KaaamNow की टीम हैं।'),
    ('order_complete', 'hi', 'whatsapp', 'business', 'काम पूरा हुआ', '{greeting}
{job} पूरा मार्क हो गया। ✅
वर्कर के साथ इसे निभाने के लिए शुक्रिया। {voice}
कुछ गड़बड़ लगे तो {support}'),
    ('order_complete', 'hi', 'email', 'business', '{job} पूरा हो गया', '{greeting}

{job} पूरा हो गया। जो काम तुमने शुरू किया था, वह खत्म हो चुका है।

इसे ठीक से जोड़ने के लिए शुक्रिया। साफ काम और पूरा काम, दोनों ज़रूरी हैं। {voice}

इस पूरे होने में कुछ गलत लगे तो {support} को बताना। हम KaaamNow की टीम हैं।'),
    ('login', 'ta', 'whatsapp', 'worker', 'மீண்டும் வந்தீங்க', '{greeting}
உங்க {role} அக்கவுண்ட் {when}-க்கு திறந்தது. நீங்க தான் என்றால் மீண்டும் வரவேற்கிறோம்.
{voice}
நீங்க இல்லனா எங்களை எழுதுங்க. அக்கவுண்ட்டை பாதுகாக்க உதவுவோம். {support} 🔐'),
    ('login', 'ta', 'email', 'worker', 'மீண்டும் வந்தீங்க', '{greeting}

உங்க {role} அக்கவுண்ட் {when}-க்கு திறந்தது. நீங்க தான் என்றால் மீண்டும் வரவேற்கிறோம்.

{voice}

நீங்க இல்லனா எங்களை எழுதுங்க. அக்கவுண்ட்டை பாதுகாக்க உதவுவோம். {support}'),
    ('login', 'ta', 'whatsapp', 'business', 'மீண்டும் வந்தீங்க', '{greeting}
உங்க {role} அக்கவுண்ட் {when}-க்கு திறந்தது. நீங்க தான் என்றால் மீண்டும் வரவேற்கிறோம். வேலைகளும் வொர்க்கர்களும் அங்கேயே இருக்காங்க.
{voice}
நீங்க இல்லனா எங்களை எழுதுங்க. அக்கவுண்ட்டை பாதுகாக்க உதவுவோம். {support} 🔐'),
    ('login', 'ta', 'email', 'business', 'மீண்டும் வந்தீங்க', '{greeting}

உங்க {role} அக்கவுண்ட் {when}-க்கு திறந்தது. நீங்க தான் என்றால் மீண்டும் வரவேற்கிறோம். வேலைகளும் வொர்க்கர்களும் அங்கேயே இருக்காங்க.

{voice}

நீங்க இல்லனா எங்களை எழுதுங்க. அக்கவுண்ட்டை பாதுகாக்க உதவுவோம். {support}'),
    ('signup', 'ta', 'whatsapp', 'worker', 'KaaamNow-க்கு வரவேற்பு', '{greeting}
நீங்க {role} ஆக சேர்ந்தீங்க. 🚀 உங்களுக்குப் பொருந்தும் வேலையைப் பாருங்க.
{voice}
{support}'),
    ('signup', 'ta', 'email', 'worker', 'KaaamNow-க்கு வரவேற்பு, {name}', '{greeting}

நீங்க {role} ஆக சேர்ந்தீங்க. 🚀 உங்களுக்குப் பொருந்தும் வேலையைப் பாருங்க.

{voice}

நாங்க KaaamNow குழு. சிக்கினா எங்களை எழுதுங்க. {support}'),
    ('signup', 'ta', 'whatsapp', 'business', 'KaaamNow-க்கு வரவேற்பு', '{greeting}
நீங்க {role} ஆக சேர்ந்தீங்க. 🚀 வேலை தயாரானதும் வொர்க்கர்களை அழைக்கலாம்.
{voice}
{support}'),
    ('signup', 'ta', 'email', 'business', 'KaaamNow-க்கு வரவேற்பு, {name}', '{greeting}

நீங்க {role} ஆக சேர்ந்தீங்க. 🚀 வேலை தயாரானதும் வொர்க்கர்களை அழைக்கலாம்.

{voice}

நாங்க KaaamNow குழு. சிக்கினா எங்களை எழுதுங்க. {support}'),
    ('order_complete', 'ta', 'whatsapp', 'worker', 'வேலை முடிந்தது', '{greeting}
{job} முடிஞ்சுது. 💪 இதை முடிச்சதற்கு நன்றி. இந்த உழைப்பு முக்கியம்.
{voice}
{support}'),
    ('order_complete', 'ta', 'email', 'worker', 'வேலை முடிந்தது', '{greeting}

{job} முடிஞ்சுது. 💪 இதை முடிச்சதற்கு நன்றி. இந்த உழைப்பு முக்கியம்.

{voice}

நாங்க KaaamNow குழு. சிக்கினா எங்களை எழுதுங்க. {support}'),
    ('order_complete', 'ta', 'whatsapp', 'business', 'வேலை முடிந்தது', '{greeting}
{job} முடிஞ்சுது. ✅ வொர்க்கரோட சேர்ந்து இதை நடத்தியதற்கு நன்றி.
{voice}
{support}'),
    ('order_complete', 'ta', 'email', 'business', 'வேலை முடிந்தது', '{greeting}

{job} முடிஞ்சுது. ✅ வொர்க்கரோட சேர்ந்து இதை நடத்தியதற்கு நன்றி.

{voice}

நாங்க KaaamNow குழு. சிக்கினா எங்களை எழுதுங்க. {support}'),
    ('login', 'te', 'whatsapp', 'worker', 'మళ్లీ వచ్చారు', '{greeting}
మీ {role} ఖాతా {when}కి తెరుచుకుంది. మీరే అయితే తిరిగి స్వాగతం.
{voice}
మీరు కాకపోతే మాకు రాయండి. ఖాతాను సురక్షితం చేయడంలో సహాయం చేస్తాం. {support} 🔐'),
    ('login', 'te', 'email', 'worker', 'మళ్లీ వచ్చారు', '{greeting}

మీ {role} ఖాతా {when}కి తెరుచుకుంది. మీరే అయితే తిరిగి స్వాగతం.

{voice}

మీరు కాకపోతే మాకు రాయండి. ఖాతాను సురక్షితం చేయడంలో సహాయం చేస్తాం. {support}'),
    ('login', 'te', 'whatsapp', 'business', 'మళ్లీ వచ్చారు', '{greeting}
మీ {role} ఖాతా {when}కి తెరుచుకుంది. మీరే అయితే తిరిగి స్వాగతం. పనులు మరియు వర్కర్లు అక్కడే ఉన్నారు.
{voice}
మీరు కాకపోతే మాకు రాయండి. ఖాతాను సురక్షితం చేయడంలో సహాయం చేస్తాం. {support} 🔐'),
    ('login', 'te', 'email', 'business', 'మళ్లీ వచ్చారు', '{greeting}

మీ {role} ఖాతా {when}కి తెరుచుకుంది. మీరే అయితే తిరిగి స్వాగతం. పనులు మరియు వర్కర్లు అక్కడే ఉన్నారు.

{voice}

మీరు కాకపోతే మాకు రాయండి. ఖాతాను సురక్షితం చేయడంలో సహాయం చేస్తాం. {support}'),
    ('signup', 'te', 'whatsapp', 'worker', 'KaaamNowకి స్వాగతం', '{greeting}
మీరు {role}గా చేరారు. 🚀 మీకు సరిపడే పని చూడండి.
{voice}
{support}'),
    ('signup', 'te', 'email', 'worker', 'KaaamNowకి స్వాగతం, {name}', '{greeting}

మీరు {role}గా చేరారు. 🚀 మీకు సరిపడే పని చూడండి.

{voice}

మేము KaaamNow బృందం. ఇరుక్కుంటే మాకు రాయండి. {support}'),
    ('signup', 'te', 'whatsapp', 'business', 'KaaamNowకి స్వాగతం', '{greeting}
మీరు {role}గా చేరారు. 🚀 పని సిద్ధమైతే వర్కర్లను చేరుకోవచ్చు.
{voice}
{support}'),
    ('signup', 'te', 'email', 'business', 'KaaamNowకి స్వాగతం, {name}', '{greeting}

మీరు {role}గా చేరారు. 🚀 పని సిద్ధమైతే వర్కర్లను చేరుకోవచ్చు.

{voice}

మేము KaaamNow బృందం. ఇరుక్కుంటే మాకు రాయండి. {support}'),
    ('order_complete', 'te', 'whatsapp', 'worker', 'పని పూర్తయింది', '{greeting}
{job} పూర్తయింది. 💪 దీన్ని ముగించినందుకు ధన్యవాదాలు. ఈ కష్టం ముఖ్యం.
{voice}
{support}'),
    ('order_complete', 'te', 'email', 'worker', 'పని పూర్తయింది', '{greeting}

{job} పూర్తయింది. 💪 దీన్ని ముగించినందుకు ధన్యవాదాలు. ఈ కష్టం ముఖ్యం.

{voice}

మేము KaaamNow బృందం. ఇరుక్కుంటే మాకు రాయండి. {support}'),
    ('order_complete', 'te', 'whatsapp', 'business', 'పని పూర్తయింది', '{greeting}
{job} పూర్తయింది. ✅ వర్కర్‌తో కలిసి దీన్ని నడిపినందుకు ధన్యవాదాలు.
{voice}
{support}'),
    ('order_complete', 'te', 'email', 'business', 'పని పూర్తయింది', '{greeting}

{job} పూర్తయింది. ✅ వర్కర్‌తో కలిసి దీన్ని నడిపినందుకు ధన్యవాదాలు.

{voice}

మేము KaaamNow బృందం. ఇరుక్కుంటే మాకు రాయండి. {support}'),
    ('login', 'kn', 'whatsapp', 'worker', 'ಮತ್ತೆ ಬಂದಿದ್ದೀರಿ', '{greeting}
ನಿಮ್ಮ {role} ಖಾತೆ {when}ಗೆ ತೆರೆಯಿತು. ನೀವೇ ಆದರೆ ಮತ್ತೆ ಸ್ವಾಗತ.
{voice}
ನೀವಲ್ಲದಿದ್ದರೆ ನಮಗೆ ಬರೆಯಿರಿ. ಖಾತೆಯನ್ನು ಸುರಕ್ಷಿತವಾಗಿಡಲು ಸಹಾಯ ಮಾಡ್ತೇವೆ. {support} 🔐'),
    ('login', 'kn', 'email', 'worker', 'ಮತ್ತೆ ಬಂದಿದ್ದೀರಿ', '{greeting}

ನಿಮ್ಮ {role} ಖಾತೆ {when}ಗೆ ತೆರೆಯಿತು. ನೀವೇ ಆದರೆ ಮತ್ತೆ ಸ್ವಾಗತ.

{voice}

ನೀವಲ್ಲದಿದ್ದರೆ ನಮಗೆ ಬರೆಯಿರಿ. ಖಾತೆಯನ್ನು ಸುರಕ್ಷಿತವಾಗಿಡಲು ಸಹಾಯ ಮಾಡ್ತೇವೆ. {support}'),
    ('login', 'kn', 'whatsapp', 'business', 'ಮತ್ತೆ ಬಂದಿದ್ದೀರಿ', '{greeting}
ನಿಮ್ಮ {role} ಖಾತೆ {when}ಗೆ ತೆರೆಯಿತು. ನೀವೇ ಆದರೆ ಮತ್ತೆ ಸ್ವಾಗತ. ಕೆಲಸ ಮತ್ತು ವರ್ಕರ್ ಅಲ್ಲೇ ಇದ್ದಾರೆ.
{voice}
ನೀವಲ್ಲದಿದ್ದರೆ ನಮಗೆ ಬರೆಯಿರಿ. ಖಾತೆಯನ್ನು ಸುರಕ್ಷಿತವಾಗಿಡಲು ಸಹಾಯ ಮಾಡ್ತೇವೆ. {support} 🔐'),
    ('login', 'kn', 'email', 'business', 'ಮತ್ತೆ ಬಂದಿದ್ದೀರಿ', '{greeting}

ನಿಮ್ಮ {role} ಖಾತೆ {when}ಗೆ ತೆರೆಯಿತು. ನೀವೇ ಆದರೆ ಮತ್ತೆ ಸ್ವಾಗತ. ಕೆಲಸ ಮತ್ತು ವರ್ಕರ್ ಅಲ್ಲೇ ಇದ್ದಾರೆ.

{voice}

ನೀವಲ್ಲದಿದ್ದರೆ ನಮಗೆ ಬರೆಯಿರಿ. ಖಾತೆಯನ್ನು ಸುರಕ್ಷಿತವಾಗಿಡಲು ಸಹಾಯ ಮಾಡ್ತೇವೆ. {support}'),
    ('signup', 'kn', 'whatsapp', 'worker', 'KaaamNowಗೆ ಸ್ವಾಗತ', '{greeting}
ನೀವು {role} ಆಗಿ ಸೇರಿದ್ದೀರಿ. 🚀 ನಿಮಗೆ ಹೊಂದುವ ಕೆಲಸ ನೋಡಿ.
{voice}
{support}'),
    ('signup', 'kn', 'email', 'worker', 'KaaamNowಗೆ ಸ್ವಾಗತ, {name}', '{greeting}

ನೀವು {role} ಆಗಿ ಸೇರಿದ್ದೀರಿ. 🚀 ನಿಮಗೆ ಹೊಂದುವ ಕೆಲಸ ನೋಡಿ.

{voice}

ನಾವು KaaamNow ತಂಡ. ಸಿಕ್ಕಿಬಿದ್ದರೆ ನಮಗೆ ಬರೆಯಿರಿ. {support}'),
    ('signup', 'kn', 'whatsapp', 'business', 'KaaamNowಗೆ ಸ್ವಾಗತ', '{greeting}
ನೀವು {role} ಆಗಿ ಸೇರಿದ್ದೀರಿ. 🚀 ಕೆಲಸ ಸಿದ್ಧವಾದರೆ ವರ್ಕರ್‌ಗಳನ್ನು ತಲುಪಬಹುದು.
{voice}
{support}'),
    ('signup', 'kn', 'email', 'business', 'KaaamNowಗೆ ಸ್ವಾಗತ, {name}', '{greeting}

ನೀವು {role} ಆಗಿ ಸೇರಿದ್ದೀರಿ. 🚀 ಕೆಲಸ ಸಿದ್ಧವಾದರೆ ವರ್ಕರ್‌ಗಳನ್ನು ತಲುಪಬಹುದು.

{voice}

ನಾವು KaaamNow ತಂಡ. ಸಿಕ್ಕಿಬಿದ್ದರೆ ನಮಗೆ ಬರೆಯಿರಿ. {support}'),
    ('order_complete', 'kn', 'whatsapp', 'worker', 'ಕೆಲಸ ಮುಗಿಯಿತು', '{greeting}
{job} ಮುಗಿಯಿತು. 💪 ಇದನ್ನು ಮುಗಿಸಿದ್ದಕ್ಕೆ ಧನ್ಯವಾದ. ಈ ಶ್ರಮ ಮುಖ್ಯ.
{voice}
{support}'),
    ('order_complete', 'kn', 'email', 'worker', 'ಕೆಲಸ ಮುಗಿಯಿತು', '{greeting}

{job} ಮುಗಿಯಿತು. 💪 ಇದನ್ನು ಮುಗಿಸಿದ್ದಕ್ಕೆ ಧನ್ಯವಾದ. ಈ ಶ್ರಮ ಮುಖ್ಯ.

{voice}

ನಾವು KaaamNow ತಂಡ. ಸಿಕ್ಕಿಬಿದ್ದರೆ ನಮಗೆ ಬರೆಯಿರಿ. {support}'),
    ('order_complete', 'kn', 'whatsapp', 'business', 'ಕೆಲಸ ಮುಗಿಯಿತು', '{greeting}
{job} ಮುಗಿಯಿತು. ✅ ವರ್ಕರ್ ಜೊತೆ ಇದನ್ನು ನಡೆಸಿದ್ದಕ್ಕೆ ಧನ್ಯವಾದ.
{voice}
{support}'),
    ('order_complete', 'kn', 'email', 'business', 'ಕೆಲಸ ಮುಗಿಯಿತು', '{greeting}

{job} ಮುಗಿಯಿತು. ✅ ವರ್ಕರ್ ಜೊತೆ ಇದನ್ನು ನಡೆಸಿದ್ದಕ್ಕೆ ಧನ್ಯವಾದ.

{voice}

ನಾವು KaaamNow ತಂಡ. ಸಿಕ್ಕಿಬಿದ್ದರೆ ನಮಗೆ ಬರೆಯಿರಿ. {support}'),
    ('login', 'ml', 'whatsapp', 'worker', 'വീണ്ടും വന്നു', '{greeting}
നിങ്ങളുടെ {role} അക്കൗണ്ട് {when}-ന് തുറന്നു. നിങ്ങൾ തന്നെയാണെങ്കിൽ വീണ്ടും സ്വാഗതം.
{voice}
നിങ്ങൾ അല്ലെങ്കിൽ ഞങ്ങൾക്ക് എഴുതൂ. അക്കൗണ്ട് സുരക്ഷിതമാക്കാൻ സഹായിക്കും. {support} 🔐'),
    ('login', 'ml', 'email', 'worker', 'വീണ്ടും വന്നു', '{greeting}

നിങ്ങളുടെ {role} അക്കൗണ്ട് {when}-ന് തുറന്നു. നിങ്ങൾ തന്നെയാണെങ്കിൽ വീണ്ടും സ്വാഗതം.

{voice}

നിങ്ങൾ അല്ലെങ്കിൽ ഞങ്ങൾക്ക് എഴുതൂ. അക്കൗണ്ട് സുരക്ഷിതമാക്കാൻ സഹായിക്കും. {support}'),
    ('login', 'ml', 'whatsapp', 'business', 'വീണ്ടും വന്നു', '{greeting}
നിങ്ങളുടെ {role} അക്കൗണ്ട് {when}-ന് തുറന്നു. നിങ്ങൾ തന്നെയാണെങ്കിൽ വീണ്ടും സ്വാഗതം. ജോലികളും വർക്കർമാരും അവിടെ തന്നെ.
{voice}
നിങ്ങൾ അല്ലെങ്കിൽ ഞങ്ങൾക്ക് എഴുതൂ. അക്കൗണ്ട് സുരക്ഷിതമാക്കാൻ സഹായിക്കും. {support} 🔐'),
    ('login', 'ml', 'email', 'business', 'വീണ്ടും വന്നു', '{greeting}

നിങ്ങളുടെ {role} അക്കൗണ്ട് {when}-ന് തുറന്നു. നിങ്ങൾ തന്നെയാണെങ്കിൽ വീണ്ടും സ്വാഗതം. ജോലികളും വർക്കർമാരും അവിടെ തന്നെ.

{voice}

നിങ്ങൾ അല്ലെങ്കിൽ ഞങ്ങൾക്ക് എഴുതൂ. അക്കൗണ്ട് സുരക്ഷിതമാക്കാൻ സഹായിക്കും. {support}'),
    ('signup', 'ml', 'whatsapp', 'worker', 'KaaamNow-യിലേക്ക് സ്വാഗതം', '{greeting}
നിങ്ങൾ {role} ആയി ചേർന്നു. 🚀 നിങ്ങൾക്ക് ചേരുന്ന ജോലി നോക്കൂ.
{voice}
{support}'),
    ('signup', 'ml', 'email', 'worker', 'KaaamNow-യിലേക്ക് സ്വാഗതം, {name}', '{greeting}

നിങ്ങൾ {role} ആയി ചേർന്നു. 🚀 നിങ്ങൾക്ക് ചേരുന്ന ജോലി നോക്കൂ.

{voice}

ഞങ്ങൾ KaaamNow ടീമാണ്. കുഴച്ചാൽ ഞങ്ങൾക്ക് എഴുതൂ. {support}'),
    ('signup', 'ml', 'whatsapp', 'business', 'KaaamNow-യിലേക്ക് സ്വാഗതം', '{greeting}
നിങ്ങൾ {role} ആയി ചേർന്നു. 🚀 ജോലി തയ്യാറായാൽ വർക്കർമാരെ എത്താം.
{voice}
{support}'),
    ('signup', 'ml', 'email', 'business', 'KaaamNow-യിലേക്ക് സ്വാഗതം, {name}', '{greeting}

നിങ്ങൾ {role} ആയി ചേർന്നു. 🚀 ജോലി തയ്യാറായാൽ വർക്കർമാരെ എത്താം.

{voice}

ഞങ്ങൾ KaaamNow ടീമാണ്. കുഴച്ചാൽ ഞങ്ങൾക്ക് എഴുതൂ. {support}'),
    ('order_complete', 'ml', 'whatsapp', 'worker', 'ജോലി കഴിഞ്ഞു', '{greeting}
{job} കഴിഞ്ഞു. 💪 ഇത് തീർത്തതിന് നന്ദി. ഈ അധ്വാനം പ്രധാനമാണ്.
{voice}
{support}'),
    ('order_complete', 'ml', 'email', 'worker', 'ജോലി കഴിഞ്ഞു', '{greeting}

{job} കഴിഞ്ഞു. 💪 ഇത് തീർത്തതിന് നന്ദി. ഈ അധ്വാനം പ്രധാനമാണ്.

{voice}

ഞങ്ങൾ KaaamNow ടീമാണ്. കുഴച്ചാൽ ഞങ്ങൾക്ക് എഴുതൂ. {support}'),
    ('order_complete', 'ml', 'whatsapp', 'business', 'ജോലി കഴിഞ്ഞു', '{greeting}
{job} കഴിഞ്ഞു. ✅ വർക്കറോടൊപ്പം ഇത് നടത്തിയതിന് നന്ദി.
{voice}
{support}'),
    ('order_complete', 'ml', 'email', 'business', 'ജോലി കഴിഞ്ഞു', '{greeting}

{job} കഴിഞ്ഞു. ✅ വർക്കറോടൊപ്പം ഇത് നടത്തിയതിന് നന്ദി.

{voice}

ഞങ്ങൾ KaaamNow ടീമാണ്. കുഴച്ചാൽ ഞങ്ങൾക്ക് എഴുതൂ. {support}'),
    ('login', 'mr', 'whatsapp', 'worker', 'परत आलास', '{greeting}
तुझा {role} खाता {when} ला उघडला. तूच असशील तर परत स्वागत.
{voice}
तू नसशील तर आम्हाला लिही. खाते सुरक्षित करायला मदत करू. {support} 🔐'),
    ('login', 'mr', 'email', 'worker', 'परत आलास', '{greeting}

तुझा {role} खाता {when} ला उघडला. तूच असशील तर परत स्वागत.

{voice}

तू नसशील तर आम्हाला लिही. खाते सुरक्षित करायला मदत करू. {support}'),
    ('login', 'mr', 'whatsapp', 'business', 'परत आलास', '{greeting}
तुझा {role} खाता {when} ला उघडला. तूच असशील तर परत स्वागत. काम आणि वर्कर तिथेच आहेत.
{voice}
तू नसशील तर आम्हाला लिही. खाते सुरक्षित करायला मदत करू. {support} 🔐'),
    ('login', 'mr', 'email', 'business', 'परत आलास', '{greeting}

तुझा {role} खाता {when} ला उघडला. तूच असशील तर परत स्वागत. काम आणि वर्कर तिथेच आहेत.

{voice}

तू नसशील तर आम्हाला लिही. खाते सुरक्षित करायला मदत करू. {support}'),
    ('signup', 'mr', 'whatsapp', 'worker', 'KaaamNow मध्ये स्वागत', '{greeting}
तू {role} म्हणून सामील झाला आहेस. 🚀 तुझ्या लायकीचं काम बघ.
{voice}
{support}'),
    ('signup', 'mr', 'email', 'worker', 'KaaamNow मध्ये स्वागत, {name}', '{greeting}

तू {role} म्हणून सामील झाला आहेस. 🚀 तुझ्या लायकीचं काम बघ.

{voice}

आम्ही KaaamNow टीम आहोत. अडकशील तर आम्हाला लिही. {support}'),
    ('signup', 'mr', 'whatsapp', 'business', 'KaaamNow मध्ये स्वागत', '{greeting}
तू {role} म्हणून सामील झाला आहेस. 🚀 काम तयार असेल तर वर्करपर्यंत पोहोचू शकतोस.
{voice}
{support}'),
    ('signup', 'mr', 'email', 'business', 'KaaamNow मध्ये स्वागत, {name}', '{greeting}

तू {role} म्हणून सामील झाला आहेस. 🚀 काम तयार असेल तर वर्करपर्यंत पोहोचू शकतोस.

{voice}

आम्ही KaaamNow टीम आहोत. अडकशील तर आम्हाला लिही. {support}'),
    ('order_complete', 'mr', 'whatsapp', 'worker', 'काम संपले', '{greeting}
{job} संपला. 💪 हे पूर्ण केल्याबद्दल धन्यवाद. ही मेहनत महत्त्वाची आहे.
{voice}
{support}'),
    ('order_complete', 'mr', 'email', 'worker', 'काम संपले', '{greeting}

{job} संपला. 💪 हे पूर्ण केल्याबद्दल धन्यवाद. ही मेहनत महत्त्वाची आहे.

{voice}

आम्ही KaaamNow टीम आहोत. अडकशील तर आम्हाला लिही. {support}'),
    ('order_complete', 'mr', 'whatsapp', 'business', 'काम संपले', '{greeting}
{job} संपला. ✅ वर्करसोबत हे चालवल्याबद्दल धन्यवाद.
{voice}
{support}'),
    ('order_complete', 'mr', 'email', 'business', 'काम संपले', '{greeting}

{job} संपला. ✅ वर्करसोबत हे चालवल्याबद्दल धन्यवाद.

{voice}

आम्ही KaaamNow टीम आहोत. अडकशील तर आम्हाला लिही. {support}'),
    ('login', 'bn', 'whatsapp', 'worker', 'আবার এসেছ', '{greeting}
তোমার {role} অ্যাকাউন্ট {when}-এ খুলেছে। তুমিই হলে আবার স্বাগত।
{voice}
তুমি না হলে আমাদের লেখো। অ্যাকাউন্ট সুরক্ষিত করতে সাহায্য করব। {support} 🔐'),
    ('login', 'bn', 'email', 'worker', 'আবার এসেছ', '{greeting}

তোমার {role} অ্যাকাউন্ট {when}-এ খুলেছে। তুমিই হলে আবার স্বাগত।

{voice}

তুমি না হলে আমাদের লেখো। অ্যাকাউন্ট সুরক্ষিত করতে সাহায্য করব। {support}'),
    ('login', 'bn', 'whatsapp', 'business', 'আবার এসেছ', '{greeting}
তোমার {role} অ্যাকাউন্ট {when}-এ খুলেছে। তুমিই হলে আবার স্বাগত। কাজ আর ওয়ার্কার সেখানেই আছে।
{voice}
তুমি না হলে আমাদের লেখো। অ্যাকাউন্ট সুরক্ষিত করতে সাহায্য করব। {support} 🔐'),
    ('login', 'bn', 'email', 'business', 'আবার এসেছ', '{greeting}

তোমার {role} অ্যাকাউন্ট {when}-এ খুলেছে। তুমিই হলে আবার স্বাগত। কাজ আর ওয়ার্কার সেখানেই আছে।

{voice}

তুমি না হলে আমাদের লেখো। অ্যাকাউন্ট সুরক্ষিত করতে সাহায্য করব। {support}'),
    ('signup', 'bn', 'whatsapp', 'worker', 'KaaamNow-তে স্বাগত', '{greeting}
তুমি {role} হয়ে যুক্ত হয়েছ। 🚀 নিজের মতো কাজ দেখে নাও।
{voice}
{support}'),
    ('signup', 'bn', 'email', 'worker', 'KaaamNow-তে স্বাগত, {name}', '{greeting}

তুমি {role} হয়ে যুক্ত হয়েছ। 🚀 নিজের মতো কাজ দেখে নাও।

{voice}

আমরা KaaamNow টিম। আটকালে আমাদের লেখো। {support}'),
    ('signup', 'bn', 'whatsapp', 'business', 'KaaamNow-তে স্বাগত', '{greeting}
তুমি {role} হয়ে যুক্ত হয়েছ। 🚀 কাজ তৈরি হলে ওয়ার্কারের কাছে পৌঁছাতে পারবে।
{voice}
{support}'),
    ('signup', 'bn', 'email', 'business', 'KaaamNow-তে স্বাগত, {name}', '{greeting}

তুমি {role} হয়ে যুক্ত হয়েছ। 🚀 কাজ তৈরি হলে ওয়ার্কারের কাছে পৌঁছাতে পারবে।

{voice}

আমরা KaaamNow টিম। আটকালে আমাদের লেখো। {support}'),
    ('order_complete', 'bn', 'whatsapp', 'worker', 'কাজ শেষ', '{greeting}
{job} শেষ। 💪 এটা শেষ করার জন্য ধন্যবাদ। এই পরিশ্রম গুরুত্বপূর্ণ।
{voice}
{support}'),
    ('order_complete', 'bn', 'email', 'worker', 'কাজ শেষ', '{greeting}

{job} শেষ। 💪 এটা শেষ করার জন্য ধন্যবাদ। এই পরিশ্রম গুরুত্বপূর্ণ।

{voice}

আমরা KaaamNow টিম। আটকালে আমাদের লেখো। {support}'),
    ('order_complete', 'bn', 'whatsapp', 'business', 'কাজ শেষ', '{greeting}
{job} শেষ। ✅ ওয়ার্কারের সঙ্গে এটা চালানোর জন্য ধন্যবাদ।
{voice}
{support}'),
    ('order_complete', 'bn', 'email', 'business', 'কাজ শেষ', '{greeting}

{job} শেষ। ✅ ওয়ার্কারের সঙ্গে এটা চালানোর জন্য ধন্যবাদ।

{voice}

আমরা KaaamNow টিম। আটকালে আমাদের লেখো। {support}'),
    ('login', 'gu', 'whatsapp', 'worker', 'પાછા આવ્યા', '{greeting}
તમારું {role} ખાતું {when} એ ખુલ્યું. તમે જ હો તો પાછા સ્વાગત.
{voice}
તમે ન હો તો અમને લખો. ખાતું સુરક્ષિત કરવામાં મદદ કરીશું. {support} 🔐'),
    ('login', 'gu', 'email', 'worker', 'પાછા આવ્યા', '{greeting}

તમારું {role} ખાતું {when} એ ખુલ્યું. તમે જ હો તો પાછા સ્વાગત.

{voice}

તમે ન હો તો અમને લખો. ખાતું સુરક્ષિત કરવામાં મદદ કરીશું. {support}'),
    ('login', 'gu', 'whatsapp', 'business', 'પાછા આવ્યા', '{greeting}
તમારું {role} ખાતું {when} એ ખુલ્યું. તમે જ હો તો પાછા સ્વાગત. કામ અને વર્કર ત્યાં જ છે.
{voice}
તમે ન હો તો અમને લખો. ખાતું સુરક્ષિત કરવામાં મદદ કરીશું. {support} 🔐'),
    ('login', 'gu', 'email', 'business', 'પાછા આવ્યા', '{greeting}

તમારું {role} ખાતું {when} એ ખુલ્યું. તમે જ હો તો પાછા સ્વાગત. કામ અને વર્કર ત્યાં જ છે.

{voice}

તમે ન હો તો અમને લખો. ખાતું સુરક્ષિત કરવામાં મદદ કરીશું. {support}'),
    ('signup', 'gu', 'whatsapp', 'worker', 'KaaamNowમાં સ્વાગત', '{greeting}
તમે {role} તરીકે જોડાયા છો. 🚀 તમને અનુકૂળ કામ જુઓ.
{voice}
{support}'),
    ('signup', 'gu', 'email', 'worker', 'KaaamNowમાં સ્વાગત, {name}', '{greeting}

તમે {role} તરીકે જોડાયા છો. 🚀 તમને અનુકૂળ કામ જુઓ.

{voice}

અમે KaaamNow ટીમ છીએ. અટકો તો અમને લખો. {support}'),
    ('signup', 'gu', 'whatsapp', 'business', 'KaaamNowમાં સ્વાગત', '{greeting}
તમે {role} તરીકે જોડાયા છો. 🚀 કામ તૈયાર હોય તો વર્કર સુધી પહોંચી શકો.
{voice}
{support}'),
    ('signup', 'gu', 'email', 'business', 'KaaamNowમાં સ્વાગત, {name}', '{greeting}

તમે {role} તરીકે જોડાયા છો. 🚀 કામ તૈયાર હોય તો વર્કર સુધી પહોંચી શકો.

{voice}

અમે KaaamNow ટીમ છીએ. અટકો તો અમને લખો. {support}'),
    ('order_complete', 'gu', 'whatsapp', 'worker', 'કામ પૂરું', '{greeting}
{job} પૂરું થયું. 💪 આ પૂરું કરવા બદલ આભાર. આ મહેનત મહત્વની છે.
{voice}
{support}'),
    ('order_complete', 'gu', 'email', 'worker', 'કામ પૂરું', '{greeting}

{job} પૂરું થયું. 💪 આ પૂરું કરવા બદલ આભાર. આ મહેનત મહત્વની છે.

{voice}

અમે KaaamNow ટીમ છીએ. અટકો તો અમને લખો. {support}'),
    ('order_complete', 'gu', 'whatsapp', 'business', 'કામ પૂરું', '{greeting}
{job} પૂરું થયું. ✅ વર્કર સાથે આ ચલાવવા બદલ આભાર.
{voice}
{support}'),
    ('order_complete', 'gu', 'email', 'business', 'કામ પૂરું', '{greeting}

{job} પૂરું થયું. ✅ વર્કર સાથે આ ચલાવવા બદલ આભાર.

{voice}

અમે KaaamNow ટીમ છીએ. અટકો તો અમને લખો. {support}'),
    ('login', 'pa', 'whatsapp', 'worker', 'ਮੁੜ ਆਏ', '{greeting}
ਤੁਹਾਡਾ {role} ਖਾਤਾ {when} ਤੇ ਖੁਲ੍ਹਿਆ। ਜੇ ਤੁਸੀਂ ਹੀ ਸੀ ਤਾਂ ਮੁੜ ਜੀ ਆਇਆਂ ਨੂੰ।
{voice}
ਜੇ ਤੁਸੀਂ ਨਹੀਂ ਸੀ ਤਾਂ ਸਾਨੂੰ ਲਿਖੋ। ਖਾਤਾ ਸੁਰੱਖਿਅਤ ਕਰਨ ਵਿੱਚ ਮਦਦ ਕਰਾਂਗੇ। {support} 🔐'),
    ('login', 'pa', 'email', 'worker', 'ਮੁੜ ਆਏ', '{greeting}

ਤੁਹਾਡਾ {role} ਖਾਤਾ {when} ਤੇ ਖੁਲ੍ਹਿਆ। ਜੇ ਤੁਸੀਂ ਹੀ ਸੀ ਤਾਂ ਮੁੜ ਜੀ ਆਇਆਂ ਨੂੰ।

{voice}

ਜੇ ਤੁਸੀਂ ਨਹੀਂ ਸੀ ਤਾਂ ਸਾਨੂੰ ਲਿਖੋ। ਖਾਤਾ ਸੁਰੱਖਿਅਤ ਕਰਨ ਵਿੱਚ ਮਦਦ ਕਰਾਂਗੇ। {support}'),
    ('login', 'pa', 'whatsapp', 'business', 'ਮੁੜ ਆਏ', '{greeting}
ਤੁਹਾਡਾ {role} ਖਾਤਾ {when} ਤੇ ਖੁਲ੍ਹਿਆ। ਜੇ ਤੁਸੀਂ ਹੀ ਸੀ ਤਾਂ ਮੁੜ ਜੀ ਆਇਆਂ ਨੂੰ। ਕੰਮ ਅਤੇ ਵਰਕਰ ਉੱਥੇ ਹੀ ਹਨ।
{voice}
ਜੇ ਤੁਸੀਂ ਨਹੀਂ ਸੀ ਤਾਂ ਸਾਨੂੰ ਲਿਖੋ। ਖਾਤਾ ਸੁਰੱਖਿਅਤ ਕਰਨ ਵਿੱਚ ਮਦਦ ਕਰਾਂਗੇ। {support} 🔐'),
    ('login', 'pa', 'email', 'business', 'ਮੁੜ ਆਏ', '{greeting}

ਤੁਹਾਡਾ {role} ਖਾਤਾ {when} ਤੇ ਖੁਲ੍ਹਿਆ। ਜੇ ਤੁਸੀਂ ਹੀ ਸੀ ਤਾਂ ਮੁੜ ਜੀ ਆਇਆਂ ਨੂੰ। ਕੰਮ ਅਤੇ ਵਰਕਰ ਉੱਥੇ ਹੀ ਹਨ।

{voice}

ਜੇ ਤੁਸੀਂ ਨਹੀਂ ਸੀ ਤਾਂ ਸਾਨੂੰ ਲਿਖੋ। ਖਾਤਾ ਸੁਰੱਖਿਅਤ ਕਰਨ ਵਿੱਚ ਮਦਦ ਕਰਾਂਗੇ। {support}'),
    ('signup', 'pa', 'whatsapp', 'worker', 'KaaamNow ਵਿੱਚ ਜੀ ਆਇਆਂ ਨੂੰ', '{greeting}
ਤੁਸੀਂ {role} ਬਣ ਕੇ ਜੁੜੇ ਹੋ। 🚀 ਆਪਣੇ ਵਰਗਾ ਕੰਮ ਵੇਖੋ।
{voice}
{support}'),
    ('signup', 'pa', 'email', 'worker', 'KaaamNow ਵਿੱਚ ਜੀ ਆਇਆਂ ਨੂੰ, {name}', '{greeting}

ਤੁਸੀਂ {role} ਬਣ ਕੇ ਜੁੜੇ ਹੋ। 🚀 ਆਪਣੇ ਵਰਗਾ ਕੰਮ ਵੇਖੋ।

{voice}

ਅਸੀਂ KaaamNow ਟੀਮ ਹਾਂ। ਫਸੋ ਤਾਂ ਸਾਨੂੰ ਲਿਖੋ। {support}'),
    ('signup', 'pa', 'whatsapp', 'business', 'KaaamNow ਵਿੱਚ ਜੀ ਆਇਆਂ ਨੂੰ', '{greeting}
ਤੁਸੀਂ {role} ਬਣ ਕੇ ਜੁੜੇ ਹੋ। 🚀 ਕੰਮ ਤਿਆਰ ਹੋਵੇ ਤਾਂ ਵਰਕਰ ਤੱਕ ਪਹੁੰਚ ਸਕਦੇ ਹੋ।
{voice}
{support}'),
    ('signup', 'pa', 'email', 'business', 'KaaamNow ਵਿੱਚ ਜੀ ਆਇਆਂ ਨੂੰ, {name}', '{greeting}

ਤੁਸੀਂ {role} ਬਣ ਕੇ ਜੁੜੇ ਹੋ। 🚀 ਕੰਮ ਤਿਆਰ ਹੋਵੇ ਤਾਂ ਵਰਕਰ ਤੱਕ ਪਹੁੰਚ ਸਕਦੇ ਹੋ।

{voice}

ਅਸੀਂ KaaamNow ਟੀਮ ਹਾਂ। ਫਸੋ ਤਾਂ ਸਾਨੂੰ ਲਿਖੋ। {support}'),
    ('order_complete', 'pa', 'whatsapp', 'worker', 'ਕੰਮ ਮੁੱਕਿਆ', '{greeting}
{job} ਮੁੱਕ ਗਿਆ। 💪 ਇਹ ਪੂਰਾ ਕਰਨ ਲਈ ਧੰਨਵਾਦ। ਇਹ ਮਿਹਨਤ ਮਹੱਤਵਪੂਰਨ ਹੈ।
{voice}
{support}'),
    ('order_complete', 'pa', 'email', 'worker', 'ਕੰਮ ਮੁੱਕਿਆ', '{greeting}

{job} ਮੁੱਕ ਗਿਆ। 💪 ਇਹ ਪੂਰਾ ਕਰਨ ਲਈ ਧੰਨਵਾਦ। ਇਹ ਮਿਹਨਤ ਮਹੱਤਵਪੂਰਨ ਹੈ।

{voice}

ਅਸੀਂ KaaamNow ਟੀਮ ਹਾਂ। ਫਸੋ ਤਾਂ ਸਾਨੂੰ ਲਿਖੋ। {support}'),
    ('order_complete', 'pa', 'whatsapp', 'business', 'ਕੰਮ ਮੁੱਕਿਆ', '{greeting}
{job} ਮੁੱਕ ਗਿਆ। ✅ ਵਰਕਰ ਨਾਲ ਇਹ ਚਲਾਉਣ ਲਈ ਧੰਨਵਾਦ।
{voice}
{support}'),
    ('order_complete', 'pa', 'email', 'business', 'ਕੰਮ ਮੁੱਕਿਆ', '{greeting}

{job} ਮੁੱਕ ਗਿਆ। ✅ ਵਰਕਰ ਨਾਲ ਇਹ ਚਲਾਉਣ ਲਈ ਧੰਨਵਾਦ।

{voice}

ਅਸੀਂ KaaamNow ਟੀਮ ਹਾਂ। ਫਸੋ ਤਾਂ ਸਾਨੂੰ ਲਿਖੋ। {support}'),
    ('login', 'or', 'whatsapp', 'worker', 'ପୁଣି ଆସିଛ', '{greeting}
ତୁମର {role} ଖାତା {when}ରେ ଖୋଲିଲା। ତୁମେ ହେଲେ ପୁଣି ସ୍ୱାଗତ।
{voice}
ତୁମେ ନୁହଁ କହିଲେ ଆମକୁ ଲେଖ। ଖାତା ସୁରକ୍ଷିତ କରିବାରେ ସାହାଯ୍ୟ କରିବୁ। {support} 🔐'),
    ('login', 'or', 'email', 'worker', 'ପୁଣି ଆସିଛ', '{greeting}

ତୁମର {role} ଖାତା {when}ରେ ଖୋଲିଲା। ତୁମେ ହେଲେ ପୁଣି ସ୍ୱାଗତ।

{voice}

ତୁମେ ନୁହଁ କହିଲେ ଆମକୁ ଲେଖ। ଖାତା ସୁରକ୍ଷିତ କରିବାରେ ସାହାଯ୍ୟ କରିବୁ। {support}'),
    ('login', 'or', 'whatsapp', 'business', 'ପୁଣି ଆସିଛ', '{greeting}
ତୁମର {role} ଖାତା {when}ରେ ଖୋଲିଲା। ତୁମେ ହେଲେ ପୁଣି ସ୍ୱାଗତ। କାମ ଓ ୱର୍କର ସେଠି ଅଛନ୍ତି।
{voice}
ତୁମେ ନୁହଁ କହିଲେ ଆମକୁ ଲେଖ। ଖାତା ସୁରକ୍ଷିତ କରିବାରେ ସାହାଯ୍ୟ କରିବୁ। {support} 🔐'),
    ('login', 'or', 'email', 'business', 'ପୁଣି ଆସିଛ', '{greeting}

ତୁମର {role} ଖାତା {when}ରେ ଖୋଲିଲା। ତୁମେ ହେଲେ ପୁଣି ସ୍ୱାଗତ। କାମ ଓ ୱର୍କର ସେଠି ଅଛନ୍ତି।

{voice}

ତୁମେ ନୁହଁ କହିଲେ ଆମକୁ ଲେଖ। ଖାତା ସୁରକ୍ଷିତ କରିବାରେ ସାହାଯ୍ୟ କରିବୁ। {support}'),
    ('signup', 'or', 'whatsapp', 'worker', 'KaaamNowକୁ ସ୍ୱାଗତ', '{greeting}
ତୁମେ {role} ହୋଇ ଯୋଗ ଦେଲ। 🚀 ନିଜ ପାଇଁ କାମ ଦେଖ।
{voice}
{support}'),
    ('signup', 'or', 'email', 'worker', 'KaaamNowକୁ ସ୍ୱାଗତ, {name}', '{greeting}

ତୁମେ {role} ହୋଇ ଯୋଗ ଦେଲ। 🚀 ନିଜ ପାଇଁ କାମ ଦେଖ।

{voice}

ଆମେ KaaamNow ଟିମ। ଅଟକିଲେ ଆମକୁ ଲେଖ। {support}'),
    ('signup', 'or', 'whatsapp', 'business', 'KaaamNowକୁ ସ୍ୱାଗତ', '{greeting}
ତୁମେ {role} ହୋଇ ଯୋଗ ଦେଲ। 🚀 କାମ ତିଆରି ହେଲେ ୱର୍କର ପାଖକୁ ଯାଇପାରିବ।
{voice}
{support}'),
    ('signup', 'or', 'email', 'business', 'KaaamNowକୁ ସ୍ୱାଗତ, {name}', '{greeting}

ତୁମେ {role} ହୋଇ ଯୋଗ ଦେଲ। 🚀 କାମ ତିଆରି ହେଲେ ୱର୍କର ପାଖକୁ ଯାଇପାରିବ।

{voice}

ଆମେ KaaamNow ଟିମ। ଅଟକିଲେ ଆମକୁ ଲେଖ। {support}'),
    ('order_complete', 'or', 'whatsapp', 'worker', 'କାମ ସରିଲା', '{greeting}
{job} ସରିଗଲା। 💪 ଏହା ସାରିଥିବାରୁ ଧନ୍ୟବାଦ। ଏହି ପରିଶ୍ରମ ଜରୁରୀ।
{voice}
{support}'),
    ('order_complete', 'or', 'email', 'worker', 'କାମ ସରିଲା', '{greeting}

{job} ସରିଗଲା। 💪 ଏହା ସାରିଥିବାରୁ ଧନ୍ୟବାଦ। ଏହି ପରିଶ୍ରମ ଜରୁରୀ।

{voice}

ଆମେ KaaamNow ଟିମ। ଅଟକିଲେ ଆମକୁ ଲେଖ। {support}'),
    ('order_complete', 'or', 'whatsapp', 'business', 'କାମ ସରିଲା', '{greeting}
{job} ସରିଗଲା। ✅ ୱର୍କର ସହ ଏହା ଚଳେଇଥିବାରୁ ଧନ୍ୟବାଦ।
{voice}
{support}'),
    ('order_complete', 'or', 'email', 'business', 'କାମ ସରିଲା', '{greeting}

{job} ସରିଗଲା। ✅ ୱର୍କର ସହ ଏହା ଚଳେଇଥିବାରୁ ଧନ୍ୟବାଦ।

{voice}

ଆମେ KaaamNow ଟିମ। ଅଟକିଲେ ଆମକୁ ଲେଖ। {support}'),
    ('login', 'ur', 'whatsapp', 'worker', 'واپس آ گئے', '{greeting}
تمہارا {role} اکاؤنٹ {when} پر کھلا۔ اگر تم ہی تھے تو واپسی مبارک۔
{voice}
اگر تم نہیں تھے تو ہمیں لکھو۔ اکاؤنٹ محفوظ کرنے میں مدد کریں گے۔ {support} 🔐'),
    ('login', 'ur', 'email', 'worker', 'واپس آ گئے', '{greeting}

تمہارا {role} اکاؤنٹ {when} پر کھلا۔ اگر تم ہی تھے تو واپسی مبارک۔

{voice}

اگر تم نہیں تھے تو ہمیں لکھو۔ اکاؤنٹ محفوظ کرنے میں مدد کریں گے۔ {support}'),
    ('login', 'ur', 'whatsapp', 'business', 'واپس آ گئے', '{greeting}
تمہارا {role} اکاؤنٹ {when} پر کھلا۔ اگر تم ہی تھے تو واپسی مبارک۔ کام اور ورکر وہیں ہیں۔
{voice}
اگر تم نہیں تھے تو ہمیں لکھو۔ اکاؤنٹ محفوظ کرنے میں مدد کریں گے۔ {support} 🔐'),
    ('login', 'ur', 'email', 'business', 'واپس آ گئے', '{greeting}

تمہارا {role} اکاؤنٹ {when} پر کھلا۔ اگر تم ہی تھے تو واپسی مبارک۔ کام اور ورکر وہیں ہیں۔

{voice}

اگر تم نہیں تھے تو ہمیں لکھو۔ اکاؤنٹ محفوظ کرنے میں مدد کریں گے۔ {support}'),
    ('signup', 'ur', 'whatsapp', 'worker', 'KaaamNow میں خوش آمدید', '{greeting}
تم {role} بن کر شامل ہوئے۔ 🚀 اپنے لائق کام دیکھو۔
{voice}
{support}'),
    ('signup', 'ur', 'email', 'worker', 'KaaamNow میں خوش آمدید, {name}', '{greeting}

تم {role} بن کر شامل ہوئے۔ 🚀 اپنے لائق کام دیکھو۔

{voice}

ہم KaaamNow ٹیم ہیں۔ اٹکو تو ہمیں لکھو۔ {support}'),
    ('signup', 'ur', 'whatsapp', 'business', 'KaaamNow میں خوش آمدید', '{greeting}
تم {role} بن کر شامل ہوئے۔ 🚀 کام تیار ہو تو ورکر تک پہنچ سکتے ہو۔
{voice}
{support}'),
    ('signup', 'ur', 'email', 'business', 'KaaamNow میں خوش آمدید, {name}', '{greeting}

تم {role} بن کر شامل ہوئے۔ 🚀 کام تیار ہو تو ورکر تک پہنچ سکتے ہو۔

{voice}

ہم KaaamNow ٹیم ہیں۔ اٹکو تو ہمیں لکھو۔ {support}'),
    ('order_complete', 'ur', 'whatsapp', 'worker', 'کام مکمل', '{greeting}
{job} مکمل ہو گیا۔ 💪 اسے ختم کرنے کا شکریہ۔ یہ محنت اہم ہے۔
{voice}
{support}'),
    ('order_complete', 'ur', 'email', 'worker', 'کام مکمل', '{greeting}

{job} مکمل ہو گیا۔ 💪 اسے ختم کرنے کا شکریہ۔ یہ محنت اہم ہے۔

{voice}

ہم KaaamNow ٹیم ہیں۔ اٹکو تو ہمیں لکھو۔ {support}'),
    ('order_complete', 'ur', 'whatsapp', 'business', 'کام مکمل', '{greeting}
{job} مکمل ہو گیا۔ ✅ ورکر کے ساتھ اسے چلانے کا شکریہ۔
{voice}
{support}'),
    ('order_complete', 'ur', 'email', 'business', 'کام مکمل', '{greeting}

{job} مکمل ہو گیا۔ ✅ ورکر کے ساتھ اسے چلانے کا شکریہ۔

{voice}

ہم KaaamNow ٹیم ہیں۔ اٹکو تو ہمیں لکھو۔ {support}')
  );

INSERT INTO customer_messages (event, language_code, channel, audience, subject, body)
SELECT event, language_code, channel, audience, subject, body
FROM (VALUES
    ('login', 'en', 'whatsapp', 'worker', 'New sign-in', '{greeting}
{hype}
Your {role} account was signed in at {when}.
If you don’t recognize this sign-in, contact {support} and we’ll help secure the account.'),
    ('login', 'en', 'email', 'worker', 'New sign-in', '{greeting}

{hype}

Your {role} account was signed in at {when}.

If you don’t recognize this sign-in, contact {support} and we’ll help secure the account.'),
    ('login', 'en', 'whatsapp', 'business', 'New sign-in', '{greeting}
{hype}
Your {role} account was signed in at {when}.
If you don’t recognize this sign-in, contact {support} and we’ll help secure the account.'),
    ('login', 'en', 'email', 'business', 'New sign-in', '{greeting}

{hype}

Your {role} account was signed in at {when}.

If you don’t recognize this sign-in, contact {support} and we’ll help secure the account.'),
    ('signup', 'en', 'whatsapp', 'worker', 'Welcome to KaaamNow', '{greeting}
{hype}
Find work that fits you.
Need a hand? Contact {support}.'),
    ('signup', 'en', 'email', 'worker', 'Welcome to KaaamNow', '{greeting}

{hype}

Find work that fits you.

Need a hand? Contact {support}.'),
    ('signup', 'en', 'whatsapp', 'business', 'Welcome to KaaamNow', '{greeting}
{hype}
Post a job and find Workers for it.
Need a hand? Contact {support}.'),
    ('signup', 'en', 'email', 'business', 'Welcome to KaaamNow', '{greeting}

{hype}

Post a job and find Workers for it.

Need a hand? Contact {support}.'),
    ('order_complete', 'en', 'whatsapp', 'worker', '🏆 BOOOOM! DONE!', '{greeting}
{hype}
{job}? DONE. 🏆
You showed up and closed it. Take the win. 💪
Something off? {support}
{voice}
{closer}'),
    ('order_complete', 'en', 'email', 'worker', '🏆 BOOOOM, {name}! Another one DONE!', '{greeting}

{hype}

You just finished {job}. 💪

That''s not a small thing. You showed up and you closed it. Give yourself a little credit.

Ready when you are. If something looks off, tell {support}.

{voice}

{closer}

Lots of loveeeeee,
Team KaaamNow ❤️'),
    ('order_complete', 'en', 'whatsapp', 'business', '✅ {job} is wrapped!', '{greeting}
{hype}
{job} is wrapped. ✅
You and your worker got it over the line.
Something off? {support}
{voice}
{closer}'),
    ('order_complete', 'en', 'email', 'business', '✅ {name}, {job} is wrapped!', '{greeting}

{hype}

{job} is complete. ✅

The work you set in motion just got finished. That''s good coordination, and it matters.

Thank you for running it with your worker. If this looks wrong, tell {support}.

{voice}

{closer}

Lots of loveeeeee,
Team KaaamNow ❤️'),
    ('login', 'hi', 'whatsapp', 'worker', 'नया साइन-इन', '{greeting}
{hype}
{when} को आपके {role} अकाउंट में साइन-इन हुआ।
अगर आपने साइन-इन नहीं किया, तो {support} पर लिखें। हम अकाउंट सुरक्षित करने में मदद करेंगे।'),
    ('login', 'hi', 'email', 'worker', 'नया साइन-इन', '{greeting}

{hype}

{when} को आपके {role} अकाउंट में साइन-इन हुआ।

अगर आपने साइन-इन नहीं किया, तो {support} पर लिखें। हम अकाउंट सुरक्षित करने में मदद करेंगे।'),
    ('login', 'hi', 'whatsapp', 'business', 'नया साइन-इन', '{greeting}
{hype}
{when} को आपके {role} अकाउंट में साइन-इन हुआ।
अगर आपने साइन-इन नहीं किया, तो {support} पर लिखें। हम अकाउंट सुरक्षित करने में मदद करेंगे।'),
    ('login', 'hi', 'email', 'business', 'नया साइन-इन', '{greeting}

{hype}

{when} को आपके {role} अकाउंट में साइन-इन हुआ।

अगर आपने साइन-इन नहीं किया, तो {support} पर लिखें। हम अकाउंट सुरक्षित करने में मदद करेंगे।'),
    ('signup', 'hi', 'whatsapp', 'worker', 'KaaamNow में स्वागत है', '{greeting}
{hype}
अपनी पसंद का काम ढूँढें।
मदद के लिए {support} पर लिखें।'),
    ('signup', 'hi', 'email', 'worker', 'KaaamNow में स्वागत है', '{greeting}

{hype}

अपनी पसंद का काम ढूँढें।

मदद के लिए {support} पर लिखें।'),
    ('signup', 'hi', 'whatsapp', 'business', 'KaaamNow में स्वागत है', '{greeting}
{hype}
काम पोस्ट करें और उसके लिए वर्कर ढूँढें।
मदद के लिए {support} पर लिखें।'),
    ('signup', 'hi', 'email', 'business', 'KaaamNow में स्वागत है', '{greeting}

{hype}

काम पोस्ट करें और उसके लिए वर्कर ढूँढें।

मदद के लिए {support} पर लिखें।'),
    ('order_complete', 'hi', 'whatsapp', 'worker', '🏆 बूम! काम खत्म!', '{greeting}
{hype}
{job}? हो गया। 🏆
तुम आए और इसे खत्म किया। यह जीत तुम्हारी है। 💪
कुछ गड़बड़ लगे तो {support}
{voice}
{closer}'),
    ('order_complete', 'hi', 'email', 'worker', '🏆 बूम {name}! एक और काम खत्म!', '{greeting}

{hype}

तुमने {job} खत्म कर दिया। 💪

यह छोटी बात नहीं। तुम आए और तुमने इसे पूरा किया। अपने आप को थोड़ा श्रेय दो।

जब मन हो, अगले के लिए तैयार रहना। कुछ गलत लगे तो {support} को बताना।

{voice}

{closer}

प्यार सहित,
टीम KaaamNow ❤️'),
    ('order_complete', 'hi', 'whatsapp', 'business', '✅ {job} निपट गया!', '{greeting}
{hype}
{job} निपट गया। ✅
तुम और तुम्हारे वर्कर ने इसे पार करा दिया।
कुछ गड़बड़ लगे तो {support}
{voice}
{closer}'),
    ('order_complete', 'hi', 'email', 'business', '✅ {name}, {job} निपट गया!', '{greeting}

{hype}

{job} पूरा हो गया। ✅

जो काम तुमने शुरू किया था, वह खत्म हो चुका है। यह अच्छा तालमेल है, और यह मायने रखता है।

वर्कर के साथ इसे निभाने के लिए शुक्रिया। कुछ गलत लगे तो {support} को बताना।

{voice}

{closer}

प्यार सहित,
टीम KaaamNow ❤️'),
    ('login', 'ta', 'whatsapp', 'worker', 'புதிய உள்நுழைவு', '{greeting}
{hype}
{when} அன்று உங்கள் {role} கணக்கில் உள்நுழைவு நடந்தது.
நீங்கள் உள்நுழையவில்லை என்றால், {support} முகவரிக்கு எழுதுங்கள். கணக்கைப் பாதுகாக்க உதவுவோம்.'),
    ('login', 'ta', 'email', 'worker', 'புதிய உள்நுழைவு', '{greeting}

{hype}

{when} அன்று உங்கள் {role} கணக்கில் உள்நுழைவு நடந்தது.

நீங்கள் உள்நுழையவில்லை என்றால், {support} முகவரிக்கு எழுதுங்கள். கணக்கைப் பாதுகாக்க உதவுவோம்.'),
    ('login', 'ta', 'whatsapp', 'business', 'புதிய உள்நுழைவு', '{greeting}
{hype}
{when} அன்று உங்கள் {role} கணக்கில் உள்நுழைவு நடந்தது.
நீங்கள் உள்நுழையவில்லை என்றால், {support} முகவரிக்கு எழுதுங்கள். கணக்கைப் பாதுகாக்க உதவுவோம்.'),
    ('login', 'ta', 'email', 'business', 'புதிய உள்நுழைவு', '{greeting}

{hype}

{when} அன்று உங்கள் {role} கணக்கில் உள்நுழைவு நடந்தது.

நீங்கள் உள்நுழையவில்லை என்றால், {support} முகவரிக்கு எழுதுங்கள். கணக்கைப் பாதுகாக்க உதவுவோம்.'),
    ('signup', 'ta', 'whatsapp', 'worker', 'KaaamNow-க்கு வரவேற்கிறோம்', '{greeting}
{hype}
உங்களுக்குப் பொருத்தமான வேலையைத் தேடுங்கள்.
உதவிக்கு {support} முகவரிக்கு எழுதுங்கள்.'),
    ('signup', 'ta', 'email', 'worker', 'KaaamNow-க்கு வரவேற்கிறோம்', '{greeting}

{hype}

உங்களுக்குப் பொருத்தமான வேலையைத் தேடுங்கள்.

உதவிக்கு {support} முகவரிக்கு எழுதுங்கள்.'),
    ('signup', 'ta', 'whatsapp', 'business', 'KaaamNow-க்கு வரவேற்கிறோம்', '{greeting}
{hype}
வேலையைப் பதிவிட்டு, அதற்கான ஆட்களைத் தேடுங்கள்.
உதவிக்கு {support} முகவரிக்கு எழுதுங்கள்.'),
    ('signup', 'ta', 'email', 'business', 'KaaamNow-க்கு வரவேற்கிறோம்', '{greeting}

{hype}

வேலையைப் பதிவிட்டு, அதற்கான ஆட்களைத் தேடுங்கள்.

உதவிக்கு {support} முகவரிக்கு எழுதுங்கள்.'),
    ('order_complete', 'ta', 'whatsapp', 'worker', '🏆 பூம்! முடிஞ்சுது!', '{greeting}
{hype}
{job}? முடிஞ்சுது. 🏆
நீங்க வந்து அதை முடிச்சீங்க. இந்த ஜெய்ட் உங்களுது. 💪
ஏதும் தப்புனா {support}
{voice}
{closer}'),
    ('order_complete', 'ta', 'email', 'worker', '🏆 பூம் {name}! இன்னொன்னும் முடிஞ்சுது!', '{greeting}

{hype}

நீங்க {job} முடிச்சீங்க. 💪

இது சின்ன விஷயம் இல்ல. நீங்க வந்து அதை முடிச்சீங்க. உங்களுக்கே கொஞ்சம் கிரெடிட் குடுங்க.

அடுத்ததுக்கு தயாரா இருங்க. ஏதும் தப்புனா {support}-க்கு சொல்லுங்க.

{voice}

{closer}

அன்புடன்,
KaaamNow குழு ❤️'),
    ('order_complete', 'ta', 'whatsapp', 'business', '✅ {job} முடிஞ்சுது!', '{greeting}
{hype}
{job} முடிஞ்சுது. ✅
நீங்களும் வொர்க்கரும் இதை கடத்திட்டீங்க.
ஏதும் தப்புனா {support}
{voice}
{closer}'),
    ('order_complete', 'ta', 'email', 'business', '✅ {name}, {job} முடிஞ்சுது!', '{greeting}

{hype}

{job} முடிஞ்சுது. ✅

நீங்க ஆரம்பிச்ச வேலை முடிஞ்சுது. இது நல்ல ஒருங்கிணைப்பு, அது முக்கியம்.

வொர்க்கரோட சேர்ந்து இதை நடத்தியதற்கு நன்றி. தப்புனா {support}-க்கு சொல்லுங்க.

{voice}

{closer}

அன்புடன்,
KaaamNow குழு ❤️'),
    ('login', 'te', 'whatsapp', 'worker', 'కొత్త సైన్-ఇన్', '{greeting}
{hype}
{when} సమయంలో మీ {role} ఖాతాలో సైన్-ఇన్ జరిగింది.
మీరు సైన్-ఇన్ చేయకపోతే, {support}కి రాయండి. మీ ఖాతాను సురక్షితంగా ఉంచడంలో సహాయం చేస్తాం.'),
    ('login', 'te', 'email', 'worker', 'కొత్త సైన్-ఇన్', '{greeting}

{hype}

{when} సమయంలో మీ {role} ఖాతాలో సైన్-ఇన్ జరిగింది.

మీరు సైన్-ఇన్ చేయకపోతే, {support}కి రాయండి. మీ ఖాతాను సురక్షితంగా ఉంచడంలో సహాయం చేస్తాం.'),
    ('login', 'te', 'whatsapp', 'business', 'కొత్త సైన్-ఇన్', '{greeting}
{hype}
{when} సమయంలో మీ {role} ఖాతాలో సైన్-ఇన్ జరిగింది.
మీరు సైన్-ఇన్ చేయకపోతే, {support}కి రాయండి. మీ ఖాతాను సురక్షితంగా ఉంచడంలో సహాయం చేస్తాం.'),
    ('login', 'te', 'email', 'business', 'కొత్త సైన్-ఇన్', '{greeting}

{hype}

{when} సమయంలో మీ {role} ఖాతాలో సైన్-ఇన్ జరిగింది.

మీరు సైన్-ఇన్ చేయకపోతే, {support}కి రాయండి. మీ ఖాతాను సురక్షితంగా ఉంచడంలో సహాయం చేస్తాం.'),
    ('signup', 'te', 'whatsapp', 'worker', 'KaaamNowకి స్వాగతం', '{greeting}
{hype}
మీకు సరిపోయే పనిని వెతకండి.
సహాయం కోసం {support}కి రాయండి.'),
    ('signup', 'te', 'email', 'worker', 'KaaamNowకి స్వాగతం', '{greeting}

{hype}

మీకు సరిపోయే పనిని వెతకండి.

సహాయం కోసం {support}కి రాయండి.'),
    ('signup', 'te', 'whatsapp', 'business', 'KaaamNowకి స్వాగతం', '{greeting}
{hype}
పనిని పోస్ట్ చేసి, దానికి తగిన వారిని వెతకండి.
సహాయం కోసం {support}కి రాయండి.'),
    ('signup', 'te', 'email', 'business', 'KaaamNowకి స్వాగతం', '{greeting}

{hype}

పనిని పోస్ట్ చేసి, దానికి తగిన వారిని వెతకండి.

సహాయం కోసం {support}కి రాయండి.'),
    ('order_complete', 'te', 'whatsapp', 'worker', '🏆 బూమ్! అయిపోయింది!', '{greeting}
{hype}
{job}? అయిపోయింది. 🏆
మీరు వచ్చి దాన్ని ముగించారు. ఈ గెలుపు మీది. 💪
ఏదైనా తేడా ఉంటే {support}
{voice}
{closer}'),
    ('order_complete', 'te', 'email', 'worker', '🏆 బూమ్ {name}! ఇంకోటి అయిపోయింది!', '{greeting}

{hype}

మీరు {job} ముగించారు. 💪

ఇది చిన్న విషయం కాదు. మీరు వచ్చి దాన్ని పూర్తి చేశారు. మీకు మీరే కాస్త క్రెడిట్ ఇవ్వండి.

తర్వాతికి సిద్ధంగా ఉండండి. తేడా ఉంటే {support}కి చెప్పండి.

{voice}

{closer}

ప్రేమతో,
KaaamNow బృందం ❤️'),
    ('order_complete', 'te', 'whatsapp', 'business', '✅ {job} అయిపోయింది!', '{greeting}
{hype}
{job} అయిపోయింది. ✅
మీరు మరియు వర్కర్ దీన్ని దాటించారు.
ఏదైనా తేడా ఉంటే {support}
{voice}
{closer}'),
    ('order_complete', 'te', 'email', 'business', '✅ {name}, {job} అయిపోయింది!', '{greeting}

{hype}

{job} పూర్తయింది. ✅

మీరు మొదలుపెట్టిన పని అయిపోయింది. ఇది మంచి సమన్వయం, అది ముఖ్యం.

వర్కర్‌తో కలిసి దీన్ని నడిపినందుకు ధన్యవాదాలు. తేడా ఉంటే {support}కి చెప్పండి.

{voice}

{closer}

ప్రేమతో,
KaaamNow బృందం ❤️'),
    ('login', 'kn', 'whatsapp', 'worker', 'ಹೊಸ ಸೈನ್-ಇನ್', '{greeting}
{hype}
{when} ಸಮಯದಲ್ಲಿ ನಿಮ್ಮ {role} ಖಾತೆಗೆ ಸೈನ್-ಇನ್ ಮಾಡಲಾಗಿದೆ.
ನೀವು ಸೈನ್-ಇನ್ ಮಾಡಿಲ್ಲದಿದ್ದರೆ, {support}ಗೆ ಬರೆಯಿರಿ. ಖಾತೆಯನ್ನು ಸುರಕ್ಷಿತವಾಗಿರಿಸಲು ನೆರವಾಗುತ್ತೇವೆ.'),
    ('login', 'kn', 'email', 'worker', 'ಹೊಸ ಸೈನ್-ಇನ್', '{greeting}

{hype}

{when} ಸಮಯದಲ್ಲಿ ನಿಮ್ಮ {role} ಖಾತೆಗೆ ಸೈನ್-ಇನ್ ಮಾಡಲಾಗಿದೆ.

ನೀವು ಸೈನ್-ಇನ್ ಮಾಡಿಲ್ಲದಿದ್ದರೆ, {support}ಗೆ ಬರೆಯಿರಿ. ಖಾತೆಯನ್ನು ಸುರಕ್ಷಿತವಾಗಿರಿಸಲು ನೆರವಾಗುತ್ತೇವೆ.'),
    ('login', 'kn', 'whatsapp', 'business', 'ಹೊಸ ಸೈನ್-ಇನ್', '{greeting}
{hype}
{when} ಸಮಯದಲ್ಲಿ ನಿಮ್ಮ {role} ಖಾತೆಗೆ ಸೈನ್-ಇನ್ ಮಾಡಲಾಗಿದೆ.
ನೀವು ಸೈನ್-ಇನ್ ಮಾಡಿಲ್ಲದಿದ್ದರೆ, {support}ಗೆ ಬರೆಯಿರಿ. ಖಾತೆಯನ್ನು ಸುರಕ್ಷಿತವಾಗಿರಿಸಲು ನೆರವಾಗುತ್ತೇವೆ.'),
    ('login', 'kn', 'email', 'business', 'ಹೊಸ ಸೈನ್-ಇನ್', '{greeting}

{hype}

{when} ಸಮಯದಲ್ಲಿ ನಿಮ್ಮ {role} ಖಾತೆಗೆ ಸೈನ್-ಇನ್ ಮಾಡಲಾಗಿದೆ.

ನೀವು ಸೈನ್-ಇನ್ ಮಾಡಿಲ್ಲದಿದ್ದರೆ, {support}ಗೆ ಬರೆಯಿರಿ. ಖಾತೆಯನ್ನು ಸುರಕ್ಷಿತವಾಗಿರಿಸಲು ನೆರವಾಗುತ್ತೇವೆ.'),
    ('signup', 'kn', 'whatsapp', 'worker', 'KaaamNowಗೆ ಸುಸ್ವಾಗತ', '{greeting}
{hype}
ನಿಮಗೆ ಹೊಂದುವ ಕೆಲಸವನ್ನು ಹುಡುಕಿ.
ಸಹಾಯಕ್ಕೆ {support}ಗೆ ಬರೆಯಿರಿ.'),
    ('signup', 'kn', 'email', 'worker', 'KaaamNowಗೆ ಸುಸ್ವಾಗತ', '{greeting}

{hype}

ನಿಮಗೆ ಹೊಂದುವ ಕೆಲಸವನ್ನು ಹುಡುಕಿ.

ಸಹಾಯಕ್ಕೆ {support}ಗೆ ಬರೆಯಿರಿ.'),
    ('signup', 'kn', 'whatsapp', 'business', 'KaaamNowಗೆ ಸುಸ್ವಾಗತ', '{greeting}
{hype}
ಕೆಲಸವನ್ನು ಪೋಸ್ಟ್ ಮಾಡಿ, ಅದಕ್ಕೆ ತಕ್ಕವರನ್ನು ಹುಡುಕಿ.
ಸಹಾಯಕ್ಕೆ {support}ಗೆ ಬರೆಯಿರಿ.'),
    ('signup', 'kn', 'email', 'business', 'KaaamNowಗೆ ಸುಸ್ವಾಗತ', '{greeting}

{hype}

ಕೆಲಸವನ್ನು ಪೋಸ್ಟ್ ಮಾಡಿ, ಅದಕ್ಕೆ ತಕ್ಕವರನ್ನು ಹುಡುಕಿ.

ಸಹಾಯಕ್ಕೆ {support}ಗೆ ಬರೆಯಿರಿ.'),
    ('order_complete', 'kn', 'whatsapp', 'worker', '🏆 ಬೂಮ್! ಮುಗಿಯಿತು!', '{greeting}
{hype}
{job}? ಮುಗಿಯಿತು. 🏆
ನೀವು ಬಂದು ಅದನ್ನು ಮುಗಿಸಿದ್ದೀರಿ. ಈ ಗೆಲುವು ನಿಮ್ಮದು. 💪
ಏನಾದರೂ ತಪ್ಪಿದ್ರೆ {support}
{voice}
{closer}'),
    ('order_complete', 'kn', 'email', 'worker', '🏆 ಬೂಮ್ {name}! ಇನ್ನೊಂದು ಮುಗಿಯಿತು!', '{greeting}

{hype}

ನೀವು {job} ಮುಗಿಸಿದ್ದೀರಿ. 💪

ಇದು ಚಿಕ್ಕ ಮಾತಲ್ಲ. ನೀವು ಬಂದು ಅದನ್ನು ಮುಗಿಸಿದ್ದೀರಿ. ನಿಮಗೆ ನೀವೇ ಸ್ವಲ್ಪ ಕ್ರೆಡಿಟ್ ಕೊಡಿ.

ಮುಂದಿನದಕ್ಕೆ ಸಿದ್ಧರಾಗಿ. ತಪ್ಪಿದ್ರೆ {support}ಗೆ ಹೇಳಿ.

{voice}

{closer}

ಪ್ರೀತಿಯಿಂದ,
KaaamNow ತಂಡ ❤️'),
    ('order_complete', 'kn', 'whatsapp', 'business', '✅ {job} ಮುಗಿಯಿತು!', '{greeting}
{hype}
{job} ಮುಗಿಯಿತು. ✅
ನೀವು ಮತ್ತು ವರ್ಕರ್ ಇದನ್ನು ದಾಟಿಸಿದ್ದೀರಿ.
ಏನಾದರೂ ತಪ್ಪಿದ್ರೆ {support}
{voice}
{closer}'),
    ('order_complete', 'kn', 'email', 'business', '✅ {name}, {job} ಮುಗಿಯಿತು!', '{greeting}

{hype}

{job} ಮುಗಿಯಿತು. ✅

ನೀವು ಶುರು ಮಾಡಿದ ಕೆಲಸ ಮುಗಿಯಿತು. ಇದು ಒಳ್ಳೆಯ ಸಮನ್ವಯ, ಅದು ಮುಖ್ಯ.

ವರ್ಕರ್ ಜೊತೆ ಇದನ್ನು ನಡೆಸಿದ್ದಕ್ಕೆ ಧನ್ಯವಾದ. ತಪ್ಪಿದ್ರೆ {support}ಗೆ ಹೇಳಿ.

{voice}

{closer}

ಪ್ರೀತಿಯಿಂದ,
KaaamNow ತಂಡ ❤️'),
    ('login', 'ml', 'whatsapp', 'worker', 'പുതിയ സൈൻ-ഇൻ', '{greeting}
{hype}
{when} സമയത്ത് നിങ്ങളുടെ {role} അക്കൗണ്ടിൽ സൈൻ ഇൻ ചെയ്തു.
സൈൻ ഇൻ ചെയ്തത് നിങ്ങളല്ലെങ്കിൽ {support} എന്ന വിലാസത്തിൽ എഴുതുക. അക്കൗണ്ട് സുരക്ഷിതമാക്കാൻ സഹായിക്കാം.'),
    ('login', 'ml', 'email', 'worker', 'പുതിയ സൈൻ-ഇൻ', '{greeting}

{hype}

{when} സമയത്ത് നിങ്ങളുടെ {role} അക്കൗണ്ടിൽ സൈൻ ഇൻ ചെയ്തു.

സൈൻ ഇൻ ചെയ്തത് നിങ്ങളല്ലെങ്കിൽ {support} എന്ന വിലാസത്തിൽ എഴുതുക. അക്കൗണ്ട് സുരക്ഷിതമാക്കാൻ സഹായിക്കാം.'),
    ('login', 'ml', 'whatsapp', 'business', 'പുതിയ സൈൻ-ഇൻ', '{greeting}
{hype}
{when} സമയത്ത് നിങ്ങളുടെ {role} അക്കൗണ്ടിൽ സൈൻ ഇൻ ചെയ്തു.
സൈൻ ഇൻ ചെയ്തത് നിങ്ങളല്ലെങ്കിൽ {support} എന്ന വിലാസത്തിൽ എഴുതുക. അക്കൗണ്ട് സുരക്ഷിതമാക്കാൻ സഹായിക്കാം.'),
    ('login', 'ml', 'email', 'business', 'പുതിയ സൈൻ-ഇൻ', '{greeting}

{hype}

{when} സമയത്ത് നിങ്ങളുടെ {role} അക്കൗണ്ടിൽ സൈൻ ഇൻ ചെയ്തു.

സൈൻ ഇൻ ചെയ്തത് നിങ്ങളല്ലെങ്കിൽ {support} എന്ന വിലാസത്തിൽ എഴുതുക. അക്കൗണ്ട് സുരക്ഷിതമാക്കാൻ സഹായിക്കാം.'),
    ('signup', 'ml', 'whatsapp', 'worker', 'KaaamNow-ലേക്ക് സ്വാഗതം', '{greeting}
{hype}
നിങ്ങൾക്ക് ചേരുന്ന ജോലി കണ്ടെത്തൂ.
സഹായത്തിന് {support} എന്ന വിലാസത്തിൽ എഴുതൂ.'),
    ('signup', 'ml', 'email', 'worker', 'KaaamNow-ലേക്ക് സ്വാഗതം', '{greeting}

{hype}

നിങ്ങൾക്ക് ചേരുന്ന ജോലി കണ്ടെത്തൂ.

സഹായത്തിന് {support} എന്ന വിലാസത്തിൽ എഴുതൂ.'),
    ('signup', 'ml', 'whatsapp', 'business', 'KaaamNow-ലേക്ക് സ്വാഗതം', '{greeting}
{hype}
ജോലി പോസ്റ്റ് ചെയ്ത് അതിന് ആളെ കണ്ടെത്തൂ.
സഹായത്തിന് {support} എന്ന വിലാസത്തിൽ എഴുതൂ.'),
    ('signup', 'ml', 'email', 'business', 'KaaamNow-ലേക്ക് സ്വാഗതം', '{greeting}

{hype}

ജോലി പോസ്റ്റ് ചെയ്ത് അതിന് ആളെ കണ്ടെത്തൂ.

സഹായത്തിന് {support} എന്ന വിലാസത്തിൽ എഴുതൂ.'),
    ('order_complete', 'ml', 'whatsapp', 'worker', '🏆 ബൂം! കഴിഞ്ഞു!', '{greeting}
{hype}
{job}? കഴിഞ്ഞു. 🏆
നിങ്ങൾ വന്ന് അത് തീർത്തു. ഈ ജയം നിങ്ങളുടേത്. 💪
എന്തെങ്കിലും തെറ്റാണെങ്കിൽ {support}
{voice}
{closer}'),
    ('order_complete', 'ml', 'email', 'worker', '🏆 ബൂം {name}! ഒന്ന് കൂടി കഴിഞ്ഞു!', '{greeting}

{hype}

നിങ്ങൾ {job} തീർത്തു. 💪

ഇത് ചെറിയ കാര്യമല്ല. നിങ്ങൾ വന്ന് അത് പൂർത്തിയാക്കി. നിങ്ങൾക്ക് തന്നെ കുറച്ച് ക്രെഡിറ്റ് കൊടുക്കൂ.

അടുത്തതിന് തയ്യാറായിരിക്കൂ. തെറ്റാണെങ്കിൽ {support}-ന് പറയൂ.

{voice}

{closer}

സ്നേഹത്തോടെ,
KaaamNow ടീം ❤️'),
    ('order_complete', 'ml', 'whatsapp', 'business', '✅ {job} കഴിഞ്ഞു!', '{greeting}
{hype}
{job} കഴിഞ്ഞു. ✅
നിങ്ങളും വർക്കറും ഇത് കടത്തി.
എന്തെങ്കിലും തെറ്റാണെങ്കിൽ {support}
{voice}
{closer}'),
    ('order_complete', 'ml', 'email', 'business', '✅ {name}, {job} കഴിഞ്ഞു!', '{greeting}

{hype}

{job} കഴിഞ്ഞു. ✅

നിങ്ങൾ തുടങ്ങിയ ജോലി കഴിഞ്ഞു. ഇത് നല്ല ഏകോപനം, അത് പ്രധാനമാണ്.

വർക്കറോടൊപ്പം ഇത് നടത്തിയതിന് നന്ദി. തെറ്റാണെങ്കിൽ {support}-ന് പറയൂ.

{voice}

{closer}

സ്നേഹത്തോടെ,
KaaamNow ടീം ❤️'),
    ('login', 'mr', 'whatsapp', 'worker', 'नवीन साइन-इन', '{greeting}
{hype}
{when} रोजी तुमच्या {role} खात्यात साइन-इन झाले.
हे साइन-इन तुम्ही केले नसेल, तर {support} वर लिहा. खाते सुरक्षित करण्यासाठी आम्ही मदत करू.'),
    ('login', 'mr', 'email', 'worker', 'नवीन साइन-इन', '{greeting}

{hype}

{when} रोजी तुमच्या {role} खात्यात साइन-इन झाले.

हे साइन-इन तुम्ही केले नसेल, तर {support} वर लिहा. खाते सुरक्षित करण्यासाठी आम्ही मदत करू.'),
    ('login', 'mr', 'whatsapp', 'business', 'नवीन साइन-इन', '{greeting}
{hype}
{when} रोजी तुमच्या {role} खात्यात साइन-इन झाले.
हे साइन-इन तुम्ही केले नसेल, तर {support} वर लिहा. खाते सुरक्षित करण्यासाठी आम्ही मदत करू.'),
    ('login', 'mr', 'email', 'business', 'नवीन साइन-इन', '{greeting}

{hype}

{when} रोजी तुमच्या {role} खात्यात साइन-इन झाले.

हे साइन-इन तुम्ही केले नसेल, तर {support} वर लिहा. खाते सुरक्षित करण्यासाठी आम्ही मदत करू.'),
    ('signup', 'mr', 'whatsapp', 'worker', 'KaaamNow वर स्वागत आहे', '{greeting}
{hype}
तुमच्या पसंतीचे काम शोधा.
मदतीसाठी {support} वर लिहा.'),
    ('signup', 'mr', 'email', 'worker', 'KaaamNow वर स्वागत आहे', '{greeting}

{hype}

तुमच्या पसंतीचे काम शोधा.

मदतीसाठी {support} वर लिहा.'),
    ('signup', 'mr', 'whatsapp', 'business', 'KaaamNow वर स्वागत आहे', '{greeting}
{hype}
काम पोस्ट करा आणि त्यासाठी कामगार शोधा.
मदतीसाठी {support} वर लिहा.'),
    ('signup', 'mr', 'email', 'business', 'KaaamNow वर स्वागत आहे', '{greeting}

{hype}

काम पोस्ट करा आणि त्यासाठी कामगार शोधा.

मदतीसाठी {support} वर लिहा.'),
    ('order_complete', 'mr', 'whatsapp', 'worker', '🏆 बूम! संपलं!', '{greeting}
{hype}
{job}? संपलं. 🏆
तू आलास आणि हे पूर्ण केलंस. ही जीत तुझी आहे. 💪
काही खटकत असेल तर {support}
{voice}
{closer}'),
    ('order_complete', 'mr', 'email', 'worker', '🏆 बूम {name}! आणखी एक संपलं!', '{greeting}

{hype}

तू {job} संपवलंस. 💪

ही छोटी गोष्ट नाही. तू आलास आणि तू हे पूर्ण केलंस. स्वतःला थोडं श्रेय दे.

पुढच्यासाठी तयार राहा. काही चुकलं असेल तर {support} ला सांग.

{voice}

{closer}

प्रेमाने,
टीम KaaamNow ❤️'),
    ('order_complete', 'mr', 'whatsapp', 'business', '✅ {job} संपलं!', '{greeting}
{hype}
{job} संपलं. ✅
तू आणि तुझा वर्कर याला पलीकडे घेऊन गेलात.
काही खटकत असेल तर {support}
{voice}
{closer}'),
    ('order_complete', 'mr', 'email', 'business', '✅ {name}, {job} संपलं!', '{greeting}

{hype}

{job} संपलं. ✅

तू सुरू केलेलं काम संपलं. हा चांगला मेळ आहे, आणि तो महत्त्वाचा आहे.

वर्करसोबत हे चालवल्याबद्दल धन्यवाद. चुकलं असेल तर {support} ला सांग.

{voice}

{closer}

प्रेमाने,
टीम KaaamNow ❤️'),
    ('login', 'bn', 'whatsapp', 'worker', 'নতুন সাইন-ইন', '{greeting}
{hype}
{when}-এ আপনার {role} অ্যাকাউন্টে সাইন-ইন হয়েছে।
আপনি সাইন-ইন করে না থাকলে {support}-এ লিখুন। অ্যাকাউন্ট সুরক্ষিত করতে আমরা সাহায্য করব।'),
    ('login', 'bn', 'email', 'worker', 'নতুন সাইন-ইন', '{greeting}

{hype}

{when}-এ আপনার {role} অ্যাকাউন্টে সাইন-ইন হয়েছে।

আপনি সাইন-ইন করে না থাকলে {support}-এ লিখুন। অ্যাকাউন্ট সুরক্ষিত করতে আমরা সাহায্য করব।'),
    ('login', 'bn', 'whatsapp', 'business', 'নতুন সাইন-ইন', '{greeting}
{hype}
{when}-এ আপনার {role} অ্যাকাউন্টে সাইন-ইন হয়েছে।
আপনি সাইন-ইন করে না থাকলে {support}-এ লিখুন। অ্যাকাউন্ট সুরক্ষিত করতে আমরা সাহায্য করব।'),
    ('login', 'bn', 'email', 'business', 'নতুন সাইন-ইন', '{greeting}

{hype}

{when}-এ আপনার {role} অ্যাকাউন্টে সাইন-ইন হয়েছে।

আপনি সাইন-ইন করে না থাকলে {support}-এ লিখুন। অ্যাকাউন্ট সুরক্ষিত করতে আমরা সাহায্য করব।'),
    ('signup', 'bn', 'whatsapp', 'worker', 'KaaamNow-তে স্বাগতম', '{greeting}
{hype}
আপনার পছন্দের কাজ খুঁজে নিন।
সাহায্যের জন্য {support}-এ লিখুন।'),
    ('signup', 'bn', 'email', 'worker', 'KaaamNow-তে স্বাগতম', '{greeting}

{hype}

আপনার পছন্দের কাজ খুঁজে নিন।

সাহায্যের জন্য {support}-এ লিখুন।'),
    ('signup', 'bn', 'whatsapp', 'business', 'KaaamNow-তে স্বাগতম', '{greeting}
{hype}
কাজ পোস্ট করুন এবং তার জন্য কর্মী খুঁজুন।
সাহায্যের জন্য {support}-এ লিখুন।'),
    ('signup', 'bn', 'email', 'business', 'KaaamNow-তে স্বাগতম', '{greeting}

{hype}

কাজ পোস্ট করুন এবং তার জন্য কর্মী খুঁজুন।

সাহায্যের জন্য {support}-এ লিখুন।'),
    ('order_complete', 'bn', 'whatsapp', 'worker', '🏆 বুম! শেষ!', '{greeting}
{hype}
{job}? হয়ে গেছে। 🏆
তুমি এসে এটা শেষ করেছ। এই জয় তোমার। 💪
কিছু গন্ডগোল লাগলে {support}
{voice}
{closer}'),
    ('order_complete', 'bn', 'email', 'worker', '🏆 বুম {name}! আরও একটা শেষ!', '{greeting}

{hype}

তুমি {job} শেষ করেছ। 💪

এটা ছোট কথা নয়। তুমি এসে এটা পুরো করেছ। নিজেকে একটু কৃতিত্ব দাও।

পরেরটার জন্য তৈরি থেকো। কিছু ভুল লাগলে {support}-কে বলো।

{voice}

{closer}

ভালোবেসে,
টিম KaaamNow ❤️'),
    ('order_complete', 'bn', 'whatsapp', 'business', '✅ {job} শেষ!', '{greeting}
{hype}
{job} শেষ। ✅
তুমি আর তোমার ওয়ার্কার এটাকে পার করিয়েছ।
কিছু গন্ডগোল লাগলে {support}
{voice}
{closer}'),
    ('order_complete', 'bn', 'email', 'business', '✅ {name}, {job} শেষ!', '{greeting}

{hype}

{job} সম্পূর্ণ। ✅

তুমি যে কাজ শুরু করেছিলে, সেটা শেষ। এটা ভালো সমন্বয়, আর এটা গুরুত্বপূর্ণ।

ওয়ার্কারের সঙ্গে এটা চালানোর জন্য ধন্যবাদ। ভুল লাগলে {support}-কে বলো।

{voice}

{closer}

ভালোবেসে,
টিম KaaamNow ❤️'),
    ('login', 'gu', 'whatsapp', 'worker', 'નવું સાઇન-ઇન', '{greeting}
{hype}
{when}ના રોજ તમારા {role} એકાઉન્ટમાં સાઇન-ઇન થયું.
જો તમે સાઇન-ઇન ન કર્યું હોય, તો {support} પર લખો. એકાઉન્ટ સુરક્ષિત કરવામાં અમે મદદ કરીશું.'),
    ('login', 'gu', 'email', 'worker', 'નવું સાઇન-ઇન', '{greeting}

{hype}

{when}ના રોજ તમારા {role} એકાઉન્ટમાં સાઇન-ઇન થયું.

જો તમે સાઇન-ઇન ન કર્યું હોય, તો {support} પર લખો. એકાઉન્ટ સુરક્ષિત કરવામાં અમે મદદ કરીશું.'),
    ('login', 'gu', 'whatsapp', 'business', 'નવું સાઇન-ઇન', '{greeting}
{hype}
{when}ના રોજ તમારા {role} એકાઉન્ટમાં સાઇન-ઇન થયું.
જો તમે સાઇન-ઇન ન કર્યું હોય, તો {support} પર લખો. એકાઉન્ટ સુરક્ષિત કરવામાં અમે મદદ કરીશું.'),
    ('login', 'gu', 'email', 'business', 'નવું સાઇન-ઇન', '{greeting}

{hype}

{when}ના રોજ તમારા {role} એકાઉન્ટમાં સાઇન-ઇન થયું.

જો તમે સાઇન-ઇન ન કર્યું હોય, તો {support} પર લખો. એકાઉન્ટ સુરક્ષિત કરવામાં અમે મદદ કરીશું.'),
    ('signup', 'gu', 'whatsapp', 'worker', 'KaaamNow પર સ્વાગત છે', '{greeting}
{hype}
તમને અનુકૂળ કામ શોધો.
મદદ માટે {support} પર લખો.'),
    ('signup', 'gu', 'email', 'worker', 'KaaamNow પર સ્વાગત છે', '{greeting}

{hype}

તમને અનુકૂળ કામ શોધો.

મદદ માટે {support} પર લખો.'),
    ('signup', 'gu', 'whatsapp', 'business', 'KaaamNow પર સ્વાગત છે', '{greeting}
{hype}
કામ પોસ્ટ કરો અને તેના માટે કામદારો શોધો.
મદદ માટે {support} પર લખો.'),
    ('signup', 'gu', 'email', 'business', 'KaaamNow પર સ્વાગત છે', '{greeting}

{hype}

કામ પોસ્ટ કરો અને તેના માટે કામદારો શોધો.

મદદ માટે {support} પર લખો.'),
    ('order_complete', 'gu', 'whatsapp', 'worker', '🏆 બૂમ! પૂરું!', '{greeting}
{hype}
{job}? પૂરું. 🏆
તમે આવ્યા અને આ પૂરું કર્યું. આ જીત તમારી છે. 💪
કંઈ ખટકે તો {support}
{voice}
{closer}'),
    ('order_complete', 'gu', 'email', 'worker', '🏆 બૂમ {name}! બીજું એક પૂરું!', '{greeting}

{hype}

તમે {job} પૂરું કર્યું. 💪

આ નાની વાત નથી. તમે આવ્યા અને તમે આ પૂરું કર્યું. તમારી જાતને થોડો શ્રેય આપો.

આગળના માટે તૈયાર રહો. કંઈ ખોટું લાગે તો {support} ને કહો.

{voice}

{closer}

પ્રેમથી,
ટીમ KaaamNow ❤️'),
    ('order_complete', 'gu', 'whatsapp', 'business', '✅ {job} પૂરું!', '{greeting}
{hype}
{job} પૂરું. ✅
તમે અને તમારા વર્કરે આને પાર કરાવ્યું.
કંઈ ખટકે તો {support}
{voice}
{closer}'),
    ('order_complete', 'gu', 'email', 'business', '✅ {name}, {job} પૂરું!', '{greeting}

{hype}

{job} પૂરું થયું. ✅

તમે શરૂ કરેલું કામ પૂરું થયું. આ સારો સંકલન છે, અને તે મહત્વનું છે.

વર્કર સાથે આ ચલાવવા બદલ આભાર. ખોટું લાગે તો {support} ને કહો.

{voice}

{closer}

પ્રેમથી,
ટીમ KaaamNow ❤️'),
    ('login', 'pa', 'whatsapp', 'worker', 'ਨਵਾਂ ਸਾਈਨ-ਇਨ', '{greeting}
{hype}
{when} ਵੇਲੇ ਤੁਹਾਡੇ {role} ਖਾਤੇ ਵਿੱਚ ਸਾਈਨ-ਇਨ ਹੋਇਆ।
ਜੇ ਤੁਸੀਂ ਸਾਈਨ-ਇਨ ਨਹੀਂ ਕੀਤਾ, ਤਾਂ {support} ’ਤੇ ਲਿਖੋ। ਅਸੀਂ ਖਾਤਾ ਸੁਰੱਖਿਅਤ ਕਰਨ ਵਿੱਚ ਮਦਦ ਕਰਾਂਗੇ।'),
    ('login', 'pa', 'email', 'worker', 'ਨਵਾਂ ਸਾਈਨ-ਇਨ', '{greeting}

{hype}

{when} ਵੇਲੇ ਤੁਹਾਡੇ {role} ਖਾਤੇ ਵਿੱਚ ਸਾਈਨ-ਇਨ ਹੋਇਆ।

ਜੇ ਤੁਸੀਂ ਸਾਈਨ-ਇਨ ਨਹੀਂ ਕੀਤਾ, ਤਾਂ {support} ’ਤੇ ਲਿਖੋ। ਅਸੀਂ ਖਾਤਾ ਸੁਰੱਖਿਅਤ ਕਰਨ ਵਿੱਚ ਮਦਦ ਕਰਾਂਗੇ।'),
    ('login', 'pa', 'whatsapp', 'business', 'ਨਵਾਂ ਸਾਈਨ-ਇਨ', '{greeting}
{hype}
{when} ਵੇਲੇ ਤੁਹਾਡੇ {role} ਖਾਤੇ ਵਿੱਚ ਸਾਈਨ-ਇਨ ਹੋਇਆ।
ਜੇ ਤੁਸੀਂ ਸਾਈਨ-ਇਨ ਨਹੀਂ ਕੀਤਾ, ਤਾਂ {support} ’ਤੇ ਲਿਖੋ। ਅਸੀਂ ਖਾਤਾ ਸੁਰੱਖਿਅਤ ਕਰਨ ਵਿੱਚ ਮਦਦ ਕਰਾਂਗੇ।'),
    ('login', 'pa', 'email', 'business', 'ਨਵਾਂ ਸਾਈਨ-ਇਨ', '{greeting}

{hype}

{when} ਵੇਲੇ ਤੁਹਾਡੇ {role} ਖਾਤੇ ਵਿੱਚ ਸਾਈਨ-ਇਨ ਹੋਇਆ।

ਜੇ ਤੁਸੀਂ ਸਾਈਨ-ਇਨ ਨਹੀਂ ਕੀਤਾ, ਤਾਂ {support} ’ਤੇ ਲਿਖੋ। ਅਸੀਂ ਖਾਤਾ ਸੁਰੱਖਿਅਤ ਕਰਨ ਵਿੱਚ ਮਦਦ ਕਰਾਂਗੇ।'),
    ('signup', 'pa', 'whatsapp', 'worker', 'KaaamNow ’ਤੇ ਜੀ ਆਇਆਂ ਨੂੰ', '{greeting}
{hype}
ਆਪਣੀ ਪਸੰਦ ਦਾ ਕੰਮ ਲੱਭੋ।
ਮਦਦ ਲਈ {support} ’ਤੇ ਲਿਖੋ।'),
    ('signup', 'pa', 'email', 'worker', 'KaaamNow ’ਤੇ ਜੀ ਆਇਆਂ ਨੂੰ', '{greeting}

{hype}

ਆਪਣੀ ਪਸੰਦ ਦਾ ਕੰਮ ਲੱਭੋ।

ਮਦਦ ਲਈ {support} ’ਤੇ ਲਿਖੋ।'),
    ('signup', 'pa', 'whatsapp', 'business', 'KaaamNow ’ਤੇ ਜੀ ਆਇਆਂ ਨੂੰ', '{greeting}
{hype}
ਕੰਮ ਪੋਸਟ ਕਰੋ ਅਤੇ ਉਸ ਲਈ ਵਰਕਰ ਲੱਭੋ।
ਮਦਦ ਲਈ {support} ’ਤੇ ਲਿਖੋ।'),
    ('signup', 'pa', 'email', 'business', 'KaaamNow ’ਤੇ ਜੀ ਆਇਆਂ ਨੂੰ', '{greeting}

{hype}

ਕੰਮ ਪੋਸਟ ਕਰੋ ਅਤੇ ਉਸ ਲਈ ਵਰਕਰ ਲੱਭੋ।

ਮਦਦ ਲਈ {support} ’ਤੇ ਲਿਖੋ।'),
    ('order_complete', 'pa', 'whatsapp', 'worker', '🏆 ਬੂਮ! ਮੁੱਕਿਆ!', '{greeting}
{hype}
{job}? ਹੋ ਗਿਆ। 🏆
ਤੁਸੀਂ ਆਏ ਅਤੇ ਇਹ ਪੂਰਾ ਕੀਤਾ। ਇਹ ਜਿੱਤ ਤੁਹਾਡੀ ਹੈ। 💪
ਕੁਝ ਖਟਕੇ ਤਾਂ {support}
{voice}
{closer}'),
    ('order_complete', 'pa', 'email', 'worker', '🏆 ਬੂਮ {name}! ਇੱਕ ਹੋਰ ਮੁੱਕਿਆ!', '{greeting}

{hype}

ਤੁਸੀਂ {job} ਪੂਰਾ ਕੀਤਾ। 💪

ਇਹ ਛੋਟੀ ਗੱਲ ਨਹੀਂ। ਤੁਸੀਂ ਆਏ ਅਤੇ ਤੁਸੀਂ ਇਹ ਖਤਮ ਕੀਤਾ। ਆਪਣੇ ਆਪ ਨੂੰ ਥੋੜ੍ਹਾ ਸਿਹਰਾ ਦਿਓ।

ਅਗਲੇ ਲਈ ਤਿਆਰ ਰਹੋ। ਕੁਝ ਗਲਤ ਲੱਗੇ ਤਾਂ {support} ਨੂੰ ਦੱਸੋ।

{voice}

{closer}

ਪਿਆਰ ਸਹਿਤ,
ਟੀਮ KaaamNow ❤️'),
    ('order_complete', 'pa', 'whatsapp', 'business', '✅ {job} ਮੁੱਕਿਆ!', '{greeting}
{hype}
{job} ਮੁੱਕ ਗਿਆ। ✅
ਤੁਸੀਂ ਅਤੇ ਤੁਹਾਡੇ ਵਰਕਰ ਨੇ ਇਸ ਨੂੰ ਪਾਰ ਕਰਾਇਆ।
ਕੁਝ ਖਟਕੇ ਤਾਂ {support}
{voice}
{closer}'),
    ('order_complete', 'pa', 'email', 'business', '✅ {name}, {job} ਮੁੱਕਿਆ!', '{greeting}

{hype}

{job} ਪੂਰਾ ਹੋਇਆ। ✅

ਜੋ ਕੰਮ ਤੁਸੀਂ ਸ਼ੁਰੂ ਕੀਤਾ ਸੀ, ਉਹ ਮੁੱਕ ਗਿਆ। ਇਹ ਚੰਗਾ ਤਾਲਮੇਲ ਹੈ, ਅਤੇ ਇਹ ਮਹੱਤਵਪੂਰਨ ਹੈ।

ਵਰਕਰ ਨਾਲ ਇਹ ਚਲਾਉਣ ਲਈ ਧੰਨਵਾਦ। ਗਲਤ ਲੱਗੇ ਤਾਂ {support} ਨੂੰ ਦੱਸੋ।

{voice}

{closer}

ਪਿਆਰ ਸਹਿਤ,
ਟੀਮ KaaamNow ❤️'),
    ('login', 'or', 'whatsapp', 'worker', 'ନୂଆ ସାଇନ୍-ଇନ୍', '{greeting}
{hype}
{when}ରେ ଆପଣଙ୍କ {role} ଆକାଉଣ୍ଟରେ ସାଇନ୍-ଇନ୍ ହୋଇଛି।
ଆପଣ ସାଇନ୍-ଇନ୍ କରି ନଥିଲେ, {support}କୁ ଲେଖନ୍ତୁ। ଆକାଉଣ୍ଟ ସୁରକ୍ଷିତ କରିବାରେ ଆମେ ସାହାଯ୍ୟ କରିବୁ।'),
    ('login', 'or', 'email', 'worker', 'ନୂଆ ସାଇନ୍-ଇନ୍', '{greeting}

{hype}

{when}ରେ ଆପଣଙ୍କ {role} ଆକାଉଣ୍ଟରେ ସାଇନ୍-ଇନ୍ ହୋଇଛି।

ଆପଣ ସାଇନ୍-ଇନ୍ କରି ନଥିଲେ, {support}କୁ ଲେଖନ୍ତୁ। ଆକାଉଣ୍ଟ ସୁରକ୍ଷିତ କରିବାରେ ଆମେ ସାହାଯ୍ୟ କରିବୁ।'),
    ('login', 'or', 'whatsapp', 'business', 'ନୂଆ ସାଇନ୍-ଇନ୍', '{greeting}
{hype}
{when}ରେ ଆପଣଙ୍କ {role} ଆକାଉଣ୍ଟରେ ସାଇନ୍-ଇନ୍ ହୋଇଛି।
ଆପଣ ସାଇନ୍-ଇନ୍ କରି ନଥିଲେ, {support}କୁ ଲେଖନ୍ତୁ। ଆକାଉଣ୍ଟ ସୁରକ୍ଷିତ କରିବାରେ ଆମେ ସାହାଯ୍ୟ କରିବୁ।'),
    ('login', 'or', 'email', 'business', 'ନୂଆ ସାଇନ୍-ଇନ୍', '{greeting}

{hype}

{when}ରେ ଆପଣଙ୍କ {role} ଆକାଉଣ୍ଟରେ ସାଇନ୍-ଇନ୍ ହୋଇଛି।

ଆପଣ ସାଇନ୍-ଇନ୍ କରି ନଥିଲେ, {support}କୁ ଲେଖନ୍ତୁ। ଆକାଉଣ୍ଟ ସୁରକ୍ଷିତ କରିବାରେ ଆମେ ସାହାଯ୍ୟ କରିବୁ।'),
    ('signup', 'or', 'whatsapp', 'worker', 'KaaamNowକୁ ସ୍ୱାଗତ', '{greeting}
{hype}
ଆପଣଙ୍କ ପସନ୍ଦର କାମ ଖୋଜନ୍ତୁ।
ସାହାଯ୍ୟ ପାଇଁ {support}କୁ ଲେଖନ୍ତୁ।'),
    ('signup', 'or', 'email', 'worker', 'KaaamNowକୁ ସ୍ୱାଗତ', '{greeting}

{hype}

ଆପଣଙ୍କ ପସନ୍ଦର କାମ ଖୋଜନ୍ତୁ।

ସାହାଯ୍ୟ ପାଇଁ {support}କୁ ଲେଖନ୍ତୁ।'),
    ('signup', 'or', 'whatsapp', 'business', 'KaaamNowକୁ ସ୍ୱାଗତ', '{greeting}
{hype}
କାମ ପୋଷ୍ଟ କରନ୍ତୁ ଏବଂ ସେଥିପାଇଁ କର୍ମୀ ଖୋଜନ୍ତୁ।
ସାହାଯ୍ୟ ପାଇଁ {support}କୁ ଲେଖନ୍ତୁ।'),
    ('signup', 'or', 'email', 'business', 'KaaamNowକୁ ସ୍ୱାଗତ', '{greeting}

{hype}

କାମ ପୋଷ୍ଟ କରନ୍ତୁ ଏବଂ ସେଥିପାଇଁ କର୍ମୀ ଖୋଜନ୍ତୁ।

ସାହାଯ୍ୟ ପାଇଁ {support}କୁ ଲେଖନ୍ତୁ।'),
    ('order_complete', 'or', 'whatsapp', 'worker', '🏆 ବୁମ! ସରିଲା!', '{greeting}
{hype}
{job}? ସରିଗଲା। 🏆
ତୁମେ ଆସି ଏହା ସାରିଲ। ଏହି ଜିତ ତୁମର। 💪
କିଛି ଖଟକିଲେ {support}
{voice}
{closer}'),
    ('order_complete', 'or', 'email', 'worker', '🏆 ବୁମ {name}! ଆଉ ଗୋଟିଏ ସରିଲା!', '{greeting}

{hype}

ତୁମେ {job} ସାରିଲ। 💪

ଏହା ଛୋଟ କଥା ନୁହେଁ। ତୁମେ ଆସି ଏହା ପୂରା କଲ। ନିଜକୁ ଟିକେ ଶ୍ରେୟ ଦିଅ।

ପରବର୍ତ୍ତୀ ପାଇଁ ତିଆରି ରୁହ। କିଛି ଭୁଲ ଲାଗିଲେ {support}କୁ କହ।

{voice}

{closer}

ଭଲପାଇ,
ଟିମ KaaamNow ❤️'),
    ('order_complete', 'or', 'whatsapp', 'business', '✅ {job} ସରିଲା!', '{greeting}
{hype}
{job} ସରିଗଲା। ✅
ତୁମେ ଓ ତୁମ ୱର୍କର ଏହାକୁ ପାର କରାଇଲ।
କିଛି ଖଟକିଲେ {support}
{voice}
{closer}'),
    ('order_complete', 'or', 'email', 'business', '✅ {name}, {job} ସରିଲା!', '{greeting}

{hype}

{job} ସମ୍ପୂର୍ଣ୍ଣ। ✅

ତୁମେ ଆରମ୍ଭ କରିଥିବା କାମ ସରିଗଲା। ଏହା ଭଲ ସମନ୍ୱୟ, ଆଉ ଏହା ଜରୁରୀ।

ୱର୍କର ସହ ଏହା ଚଳେଇଥିବାରୁ ଧନ୍ୟବାଦ। ଭୁଲ ଲାଗିଲେ {support}କୁ କହ।

{voice}

{closer}

ଭଲପାଇ,
ଟିମ KaaamNow ❤️'),
    ('login', 'ur', 'whatsapp', 'worker', 'نیا سائن اِن', '{greeting}
{hype}
{when} پر آپ کے {role} اکاؤنٹ میں سائن اِن ہوا۔
اگر آپ نے سائن اِن نہیں کیا تو {support} پر لکھیں۔ ہم اکاؤنٹ محفوظ کرنے میں مدد کریں گے۔'),
    ('login', 'ur', 'email', 'worker', 'نیا سائن اِن', '{greeting}

{hype}

{when} پر آپ کے {role} اکاؤنٹ میں سائن اِن ہوا۔

اگر آپ نے سائن اِن نہیں کیا تو {support} پر لکھیں۔ ہم اکاؤنٹ محفوظ کرنے میں مدد کریں گے۔'),
    ('login', 'ur', 'whatsapp', 'business', 'نیا سائن اِن', '{greeting}
{hype}
{when} پر آپ کے {role} اکاؤنٹ میں سائن اِن ہوا۔
اگر آپ نے سائن اِن نہیں کیا تو {support} پر لکھیں۔ ہم اکاؤنٹ محفوظ کرنے میں مدد کریں گے۔'),
    ('login', 'ur', 'email', 'business', 'نیا سائن اِن', '{greeting}

{hype}

{when} پر آپ کے {role} اکاؤنٹ میں سائن اِن ہوا۔

اگر آپ نے سائن اِن نہیں کیا تو {support} پر لکھیں۔ ہم اکاؤنٹ محفوظ کرنے میں مدد کریں گے۔'),
    ('signup', 'ur', 'whatsapp', 'worker', 'KaaamNow میں خوش آمدید', '{greeting}
{hype}
اپنی پسند کا کام تلاش کریں۔
مدد کے لیے {support} پر لکھیں۔'),
    ('signup', 'ur', 'email', 'worker', 'KaaamNow میں خوش آمدید', '{greeting}

{hype}

اپنی پسند کا کام تلاش کریں۔

مدد کے لیے {support} پر لکھیں۔'),
    ('signup', 'ur', 'whatsapp', 'business', 'KaaamNow میں خوش آمدید', '{greeting}
{hype}
کام پوسٹ کریں اور اس کے لیے ورکر تلاش کریں۔
مدد کے لیے {support} پر لکھیں۔'),
    ('signup', 'ur', 'email', 'business', 'KaaamNow میں خوش آمدید', '{greeting}

{hype}

کام پوسٹ کریں اور اس کے لیے ورکر تلاش کریں۔

مدد کے لیے {support} پر لکھیں۔'),
    ('order_complete', 'ur', 'whatsapp', 'worker', '🏆 بوم! ختم!', '{greeting}
{hype}
{job}? ہو گیا۔ 🏆
تم آئے اور اسے ختم کیا۔ یہ جیت تمہاری ہے۔ 💪
کچھ گڑبڑ لگے تو {support}
{voice}
{closer}'),
    ('order_complete', 'ur', 'email', 'worker', '🏆 بوم {name}! ایک اور ختم!', '{greeting}

{hype}

تم نے {job} ختم کر دیا۔ 💪

یہ چھوٹی بات نہیں۔ تم آئے اور تم نے اسے پورا کیا۔ اپنے آپ کو تھوڑا کریڈٹ دو۔

اگلے کے لیے تیار رہو۔ کچھ غلط لگے تو {support} کو بتا دو۔

{voice}

{closer}

پیار کے ساتھ,
ٹیم KaaamNow ❤️'),
    ('order_complete', 'ur', 'whatsapp', 'business', '✅ {job} نپٹ گیا!', '{greeting}
{hype}
{job} نپٹ گیا۔ ✅
تم اور تمہارے ورکر نے اسے پار کروا دیا۔
کچھ گڑبڑ لگے تو {support}
{voice}
{closer}'),
    ('order_complete', 'ur', 'email', 'business', '✅ {name}، {job} نپٹ گیا!', '{greeting}

{hype}

{job} مکمل ہو گیا۔ ✅

جو کام تم نے شروع کیا تھا، وہ ختم ہو چکا ہے۔ یہ اچھا تال میل ہے، اور یہ اہم ہے۔

ورکر کے ساتھ اسے چلانے کا شکریہ۔ غلط لگے تو {support} کو بتا دو۔

{voice}

{closer}

پیار کے ساتھ,
ٹیم KaaamNow ❤️')
) AS seed(event, language_code, channel, audience, subject, body)
WHERE NOT EXISTS (
    SELECT 1 FROM customer_messages existing
    WHERE existing.event = seed.event::varchar
      AND existing.language_code = seed.language_code::varchar
      AND existing.channel = seed.channel::varchar
      AND existing.audience = seed.audience::varchar
)
  AND NOT EXISTS (
    SELECT 1 FROM customer_messages custom
    WHERE custom.event = seed.event::varchar
      AND custom.language_code = seed.language_code::varchar
      AND custom.channel = seed.channel::varchar
      AND custom.audience = 'all'
      AND custom.body NOT IN (
    '{greeting}
Your {role} account opened at {when}.
If that was you, welcome back. {voice}
If it wasn''t you, contact {support} so we can secure it. 🔐',
    '{greeting}

Your {role} account was opened at {when}.

If that was you, welcome back. The work around you is still there when you want it. {voice}

If you don''t recognise this sign-in, write to {support} and we''ll help you secure the account. Your security matters to us.',
    '{greeting}
Your {role} account opened at {when}.
If that was you, welcome back. {voice}
If it wasn''t you, contact {support} so we can secure it. 🔐',
    '{greeting}

Your {role} account was opened at {when}.

If that was you, welcome back. Your workers and jobs are right where you left them. {voice}

If you don''t recognise this sign-in, write to {support} and we''ll help you secure the account. Your security matters to us.',
    '{greeting}
You''re in. Your {role} account is live. 🚀
Look around and pick up work that suits you. {voice}
Need us? {support}',
    '{greeting}

You''ve joined KaaamNow as a {role}. This is your place to find work that fits you, not a pile of random tasks.

Look around, take a job when it feels right, and keep going. {voice}

We''re the KaaamNow team. If you get stuck, write to {support}.',
    '{greeting}
Your {role} account is live. 🚀
You can now reach workers when the work is ready. {voice}
Need us? {support}',
    '{greeting}

You''ve joined KaaamNow as a {role}. From here you can find people who can actually do the work, and keep the job moving with them.

Post the work when you''re ready. We''ll help you reach the right workers. {voice}

We''re the KaaamNow team. If you get stuck, write to {support}.',
    '{greeting}
{job} is done. 💪
Thank you for seeing it through. That effort matters. {voice}
Anything off? {support}',
    '{greeting}

{job} is complete. That''s real work, and it counts.

Thank you for showing up and finishing it. Keep going. The next one can be yours too. {voice}

If something about this job looks wrong, tell {support}. We''re the KaaamNow team.',
    '{greeting}
{job} is marked complete. ✅
Thanks for running it well with your worker. {voice}
Anything off? {support}',
    '{greeting}

{job} is complete. The work you set in motion has been finished.

Thank you for coordinating it well. A clear job and a finished one both matter. {voice}

If something about this completion looks wrong, tell {support}. We''re the KaaamNow team.',
    '{greeting}
तुम्हारा {role} अकाउंट {when} पर खुला।
अगर तुम थे, तो वापसी मुबारक। {voice}
अगर तुम नहीं थे, तो {support} को लिखो ताकि हम अकाउंट सुरक्षित कर सकें। 🔐',
    '{greeting}

तुम्हारा {role} अकाउंट {when} पर खुला।

अगर यह तुम थे, तो स्वागत है। काम यहीं तुम्हारा इंतज़ार कर रहा है। {voice}

अगर यह लॉगिन तुम्हें पता नहीं, तो {support} पर लिखो। हम अकाउंट सुरक्षित करने में मदद करेंगे। तुम्हारी सुरक्षा हमारे लिए ज़रूरी है।',
    '{greeting}
तुम्हारा {role} अकाउंट {when} पर खुला।
अगर तुम थे, तो वापसी मुबारक। {voice}
अगर तुम नहीं थे, तो {support} को लिखो ताकि हम अकाउंट सुरक्षित कर सकें। 🔐',
    '{greeting}

तुम्हारा {role} अकाउंट {when} पर खुला।

अगर यह तुम थे, तो स्वागत है। तुम्हारे वर्कर और काम वहीं हैं जहाँ तुमने छोड़ा था। {voice}

अगर यह लॉगिन तुम्हें पता नहीं, तो {support} पर लिखो। हम अकाउंट सुरक्षित करने में मदद करेंगे। तुम्हारी सुरक्षा हमारे लिए ज़रूरी है।',
    '{greeting}
तुम आ गए। तुम्हारा {role} अकाउंट चालू है। 🚀
अपने लायक काम देखो और जब मन हो उठा लो। {voice}
अटकोगे तो {support}',
    '{greeting}

तुम KaaamNow पर {role} बनकर जुड़े हो। यहाँ अपना काम चुन सकते हो, कोई बेतरतीब लिस्ट नहीं।

इधर-उधर देखो, जो काम सही लगे उसे उठाओ, और आगे बढ़ते रहो। {voice}

हम KaaamNow की टीम हैं। अटक जाओ तो {support} पर लिख देना।',
    '{greeting}
तुम्हारा {role} अकाउंट चालू है। 🚀
अब काम तैयार हो तो वर्कर तक पहुँच सकते हो। {voice}
अटकोगे तो {support}',
    '{greeting}

तुम KaaamNow पर {role} बनकर जुड़े हो। यहाँ से उन लोगों तक पहुँच सकते हो जो काम सच में कर सकते हैं।

जब तैयार हो, काम डालो। सही वर्कर तक पहुँचाने में हम साथ हैं। {voice}

हम KaaamNow की टीम हैं। अटक जाओ तो {support} पर लिख देना।',
    '{greeting}
{job} पूरा हो गया। 💪
इसे निभाने के लिए शुक्रिया। यह मेहनत मायने रखती है। {voice}
कुछ गड़बड़ लगे तो {support}',
    '{greeting}

{job} पूरा हो गया। यह असली काम है, और यह गिना जाता है।

आने और खत्म करने के लिए शुक्रिया। आगे भी ऐसे ही चलते रहो। {voice}

इस काम में कुछ गलत लगे तो {support} को बताना। हम KaaamNow की टीम हैं।',
    '{greeting}
{job} पूरा मार्क हो गया। ✅
वर्कर के साथ इसे निभाने के लिए शुक्रिया। {voice}
कुछ गड़बड़ लगे तो {support}',
    '{greeting}

{job} पूरा हो गया। जो काम तुमने शुरू किया था, वह खत्म हो चुका है।

इसे ठीक से जोड़ने के लिए शुक्रिया। साफ काम और पूरा काम, दोनों ज़रूरी हैं। {voice}

इस पूरे होने में कुछ गलत लगे तो {support} को बताना। हम KaaamNow की टीम हैं।',
    '{greeting}
உங்க {role} அக்கவுண்ட் {when}-க்கு திறந்தது. நீங்க தான் என்றால் மீண்டும் வரவேற்கிறோம்.
{voice}
நீங்க இல்லனா எங்களை எழுதுங்க. அக்கவுண்ட்டை பாதுகாக்க உதவுவோம். {support} 🔐',
    '{greeting}

உங்க {role} அக்கவுண்ட் {when}-க்கு திறந்தது. நீங்க தான் என்றால் மீண்டும் வரவேற்கிறோம்.

{voice}

நீங்க இல்லனா எங்களை எழுதுங்க. அக்கவுண்ட்டை பாதுகாக்க உதவுவோம். {support}',
    '{greeting}
உங்க {role} அக்கவுண்ட் {when}-க்கு திறந்தது. நீங்க தான் என்றால் மீண்டும் வரவேற்கிறோம். வேலைகளும் வொர்க்கர்களும் அங்கேயே இருக்காங்க.
{voice}
நீங்க இல்லனா எங்களை எழுதுங்க. அக்கவுண்ட்டை பாதுகாக்க உதவுவோம். {support} 🔐',
    '{greeting}

உங்க {role} அக்கவுண்ட் {when}-க்கு திறந்தது. நீங்க தான் என்றால் மீண்டும் வரவேற்கிறோம். வேலைகளும் வொர்க்கர்களும் அங்கேயே இருக்காங்க.

{voice}

நீங்க இல்லனா எங்களை எழுதுங்க. அக்கவுண்ட்டை பாதுகாக்க உதவுவோம். {support}',
    '{greeting}
நீங்க {role} ஆக சேர்ந்தீங்க. 🚀 உங்களுக்குப் பொருந்தும் வேலையைப் பாருங்க.
{voice}
{support}',
    '{greeting}

நீங்க {role} ஆக சேர்ந்தீங்க. 🚀 உங்களுக்குப் பொருந்தும் வேலையைப் பாருங்க.

{voice}

நாங்க KaaamNow குழு. சிக்கினா எங்களை எழுதுங்க. {support}',
    '{greeting}
நீங்க {role} ஆக சேர்ந்தீங்க. 🚀 வேலை தயாரானதும் வொர்க்கர்களை அழைக்கலாம்.
{voice}
{support}',
    '{greeting}

நீங்க {role} ஆக சேர்ந்தீங்க. 🚀 வேலை தயாரானதும் வொர்க்கர்களை அழைக்கலாம்.

{voice}

நாங்க KaaamNow குழு. சிக்கினா எங்களை எழுதுங்க. {support}',
    '{greeting}
{job} முடிஞ்சுது. 💪 இதை முடிச்சதற்கு நன்றி. இந்த உழைப்பு முக்கியம்.
{voice}
{support}',
    '{greeting}

{job} முடிஞ்சுது. 💪 இதை முடிச்சதற்கு நன்றி. இந்த உழைப்பு முக்கியம்.

{voice}

நாங்க KaaamNow குழு. சிக்கினா எங்களை எழுதுங்க. {support}',
    '{greeting}
{job} முடிஞ்சுது. ✅ வொர்க்கரோட சேர்ந்து இதை நடத்தியதற்கு நன்றி.
{voice}
{support}',
    '{greeting}

{job} முடிஞ்சுது. ✅ வொர்க்கரோட சேர்ந்து இதை நடத்தியதற்கு நன்றி.

{voice}

நாங்க KaaamNow குழு. சிக்கினா எங்களை எழுதுங்க. {support}',
    '{greeting}
మీ {role} ఖాతా {when}కి తెరుచుకుంది. మీరే అయితే తిరిగి స్వాగతం.
{voice}
మీరు కాకపోతే మాకు రాయండి. ఖాతాను సురక్షితం చేయడంలో సహాయం చేస్తాం. {support} 🔐',
    '{greeting}

మీ {role} ఖాతా {when}కి తెరుచుకుంది. మీరే అయితే తిరిగి స్వాగతం.

{voice}

మీరు కాకపోతే మాకు రాయండి. ఖాతాను సురక్షితం చేయడంలో సహాయం చేస్తాం. {support}',
    '{greeting}
మీ {role} ఖాతా {when}కి తెరుచుకుంది. మీరే అయితే తిరిగి స్వాగతం. పనులు మరియు వర్కర్లు అక్కడే ఉన్నారు.
{voice}
మీరు కాకపోతే మాకు రాయండి. ఖాతాను సురక్షితం చేయడంలో సహాయం చేస్తాం. {support} 🔐',
    '{greeting}

మీ {role} ఖాతా {when}కి తెరుచుకుంది. మీరే అయితే తిరిగి స్వాగతం. పనులు మరియు వర్కర్లు అక్కడే ఉన్నారు.

{voice}

మీరు కాకపోతే మాకు రాయండి. ఖాతాను సురక్షితం చేయడంలో సహాయం చేస్తాం. {support}',
    '{greeting}
మీరు {role}గా చేరారు. 🚀 మీకు సరిపడే పని చూడండి.
{voice}
{support}',
    '{greeting}

మీరు {role}గా చేరారు. 🚀 మీకు సరిపడే పని చూడండి.

{voice}

మేము KaaamNow బృందం. ఇరుక్కుంటే మాకు రాయండి. {support}',
    '{greeting}
మీరు {role}గా చేరారు. 🚀 పని సిద్ధమైతే వర్కర్లను చేరుకోవచ్చు.
{voice}
{support}',
    '{greeting}

మీరు {role}గా చేరారు. 🚀 పని సిద్ధమైతే వర్కర్లను చేరుకోవచ్చు.

{voice}

మేము KaaamNow బృందం. ఇరుక్కుంటే మాకు రాయండి. {support}',
    '{greeting}
{job} పూర్తయింది. 💪 దీన్ని ముగించినందుకు ధన్యవాదాలు. ఈ కష్టం ముఖ్యం.
{voice}
{support}',
    '{greeting}

{job} పూర్తయింది. 💪 దీన్ని ముగించినందుకు ధన్యవాదాలు. ఈ కష్టం ముఖ్యం.

{voice}

మేము KaaamNow బృందం. ఇరుక్కుంటే మాకు రాయండి. {support}',
    '{greeting}
{job} పూర్తయింది. ✅ వర్కర్‌తో కలిసి దీన్ని నడిపినందుకు ధన్యవాదాలు.
{voice}
{support}',
    '{greeting}

{job} పూర్తయింది. ✅ వర్కర్‌తో కలిసి దీన్ని నడిపినందుకు ధన్యవాదాలు.

{voice}

మేము KaaamNow బృందం. ఇరుక్కుంటే మాకు రాయండి. {support}',
    '{greeting}
ನಿಮ್ಮ {role} ಖಾತೆ {when}ಗೆ ತೆರೆಯಿತು. ನೀವೇ ಆದರೆ ಮತ್ತೆ ಸ್ವಾಗತ.
{voice}
ನೀವಲ್ಲದಿದ್ದರೆ ನಮಗೆ ಬರೆಯಿರಿ. ಖಾತೆಯನ್ನು ಸುರಕ್ಷಿತವಾಗಿಡಲು ಸಹಾಯ ಮಾಡ್ತೇವೆ. {support} 🔐',
    '{greeting}

ನಿಮ್ಮ {role} ಖಾತೆ {when}ಗೆ ತೆರೆಯಿತು. ನೀವೇ ಆದರೆ ಮತ್ತೆ ಸ್ವಾಗತ.

{voice}

ನೀವಲ್ಲದಿದ್ದರೆ ನಮಗೆ ಬರೆಯಿರಿ. ಖಾತೆಯನ್ನು ಸುರಕ್ಷಿತವಾಗಿಡಲು ಸಹಾಯ ಮಾಡ್ತೇವೆ. {support}',
    '{greeting}
ನಿಮ್ಮ {role} ಖಾತೆ {when}ಗೆ ತೆರೆಯಿತು. ನೀವೇ ಆದರೆ ಮತ್ತೆ ಸ್ವಾಗತ. ಕೆಲಸ ಮತ್ತು ವರ್ಕರ್ ಅಲ್ಲೇ ಇದ್ದಾರೆ.
{voice}
ನೀವಲ್ಲದಿದ್ದರೆ ನಮಗೆ ಬರೆಯಿರಿ. ಖಾತೆಯನ್ನು ಸುರಕ್ಷಿತವಾಗಿಡಲು ಸಹಾಯ ಮಾಡ್ತೇವೆ. {support} 🔐',
    '{greeting}

ನಿಮ್ಮ {role} ಖಾತೆ {when}ಗೆ ತೆರೆಯಿತು. ನೀವೇ ಆದರೆ ಮತ್ತೆ ಸ್ವಾಗತ. ಕೆಲಸ ಮತ್ತು ವರ್ಕರ್ ಅಲ್ಲೇ ಇದ್ದಾರೆ.

{voice}

ನೀವಲ್ಲದಿದ್ದರೆ ನಮಗೆ ಬರೆಯಿರಿ. ಖಾತೆಯನ್ನು ಸುರಕ್ಷಿತವಾಗಿಡಲು ಸಹಾಯ ಮಾಡ್ತೇವೆ. {support}',
    '{greeting}
ನೀವು {role} ಆಗಿ ಸೇರಿದ್ದೀರಿ. 🚀 ನಿಮಗೆ ಹೊಂದುವ ಕೆಲಸ ನೋಡಿ.
{voice}
{support}',
    '{greeting}

ನೀವು {role} ಆಗಿ ಸೇರಿದ್ದೀರಿ. 🚀 ನಿಮಗೆ ಹೊಂದುವ ಕೆಲಸ ನೋಡಿ.

{voice}

ನಾವು KaaamNow ತಂಡ. ಸಿಕ್ಕಿಬಿದ್ದರೆ ನಮಗೆ ಬರೆಯಿರಿ. {support}',
    '{greeting}
ನೀವು {role} ಆಗಿ ಸೇರಿದ್ದೀರಿ. 🚀 ಕೆಲಸ ಸಿದ್ಧವಾದರೆ ವರ್ಕರ್‌ಗಳನ್ನು ತಲುಪಬಹುದು.
{voice}
{support}',
    '{greeting}

ನೀವು {role} ಆಗಿ ಸೇರಿದ್ದೀರಿ. 🚀 ಕೆಲಸ ಸಿದ್ಧವಾದರೆ ವರ್ಕರ್‌ಗಳನ್ನು ತಲುಪಬಹುದು.

{voice}

ನಾವು KaaamNow ತಂಡ. ಸಿಕ್ಕಿಬಿದ್ದರೆ ನಮಗೆ ಬರೆಯಿರಿ. {support}',
    '{greeting}
{job} ಮುಗಿಯಿತು. 💪 ಇದನ್ನು ಮುಗಿಸಿದ್ದಕ್ಕೆ ಧನ್ಯವಾದ. ಈ ಶ್ರಮ ಮುಖ್ಯ.
{voice}
{support}',
    '{greeting}

{job} ಮುಗಿಯಿತು. 💪 ಇದನ್ನು ಮುಗಿಸಿದ್ದಕ್ಕೆ ಧನ್ಯವಾದ. ಈ ಶ್ರಮ ಮುಖ್ಯ.

{voice}

ನಾವು KaaamNow ತಂಡ. ಸಿಕ್ಕಿಬಿದ್ದರೆ ನಮಗೆ ಬರೆಯಿರಿ. {support}',
    '{greeting}
{job} ಮುಗಿಯಿತು. ✅ ವರ್ಕರ್ ಜೊತೆ ಇದನ್ನು ನಡೆಸಿದ್ದಕ್ಕೆ ಧನ್ಯವಾದ.
{voice}
{support}',
    '{greeting}

{job} ಮುಗಿಯಿತು. ✅ ವರ್ಕರ್ ಜೊತೆ ಇದನ್ನು ನಡೆಸಿದ್ದಕ್ಕೆ ಧನ್ಯವಾದ.

{voice}

ನಾವು KaaamNow ತಂಡ. ಸಿಕ್ಕಿಬಿದ್ದರೆ ನಮಗೆ ಬರೆಯಿರಿ. {support}',
    '{greeting}
നിങ്ങളുടെ {role} അക്കൗണ്ട് {when}-ന് തുറന്നു. നിങ്ങൾ തന്നെയാണെങ്കിൽ വീണ്ടും സ്വാഗതം.
{voice}
നിങ്ങൾ അല്ലെങ്കിൽ ഞങ്ങൾക്ക് എഴുതൂ. അക്കൗണ്ട് സുരക്ഷിതമാക്കാൻ സഹായിക്കും. {support} 🔐',
    '{greeting}

നിങ്ങളുടെ {role} അക്കൗണ്ട് {when}-ന് തുറന്നു. നിങ്ങൾ തന്നെയാണെങ്കിൽ വീണ്ടും സ്വാഗതം.

{voice}

നിങ്ങൾ അല്ലെങ്കിൽ ഞങ്ങൾക്ക് എഴുതൂ. അക്കൗണ്ട് സുരക്ഷിതമാക്കാൻ സഹായിക്കും. {support}',
    '{greeting}
നിങ്ങളുടെ {role} അക്കൗണ്ട് {when}-ന് തുറന്നു. നിങ്ങൾ തന്നെയാണെങ്കിൽ വീണ്ടും സ്വാഗതം. ജോലികളും വർക്കർമാരും അവിടെ തന്നെ.
{voice}
നിങ്ങൾ അല്ലെങ്കിൽ ഞങ്ങൾക്ക് എഴുതൂ. അക്കൗണ്ട് സുരക്ഷിതമാക്കാൻ സഹായിക്കും. {support} 🔐',
    '{greeting}

നിങ്ങളുടെ {role} അക്കൗണ്ട് {when}-ന് തുറന്നു. നിങ്ങൾ തന്നെയാണെങ്കിൽ വീണ്ടും സ്വാഗതം. ജോലികളും വർക്കർമാരും അവിടെ തന്നെ.

{voice}

നിങ്ങൾ അല്ലെങ്കിൽ ഞങ്ങൾക്ക് എഴുതൂ. അക്കൗണ്ട് സുരക്ഷിതമാക്കാൻ സഹായിക്കും. {support}',
    '{greeting}
നിങ്ങൾ {role} ആയി ചേർന്നു. 🚀 നിങ്ങൾക്ക് ചേരുന്ന ജോലി നോക്കൂ.
{voice}
{support}',
    '{greeting}

നിങ്ങൾ {role} ആയി ചേർന്നു. 🚀 നിങ്ങൾക്ക് ചേരുന്ന ജോലി നോക്കൂ.

{voice}

ഞങ്ങൾ KaaamNow ടീമാണ്. കുഴച്ചാൽ ഞങ്ങൾക്ക് എഴുതൂ. {support}',
    '{greeting}
നിങ്ങൾ {role} ആയി ചേർന്നു. 🚀 ജോലി തയ്യാറായാൽ വർക്കർമാരെ എത്താം.
{voice}
{support}',
    '{greeting}

നിങ്ങൾ {role} ആയി ചേർന്നു. 🚀 ജോലി തയ്യാറായാൽ വർക്കർമാരെ എത്താം.

{voice}

ഞങ്ങൾ KaaamNow ടീമാണ്. കുഴച്ചാൽ ഞങ്ങൾക്ക് എഴുതൂ. {support}',
    '{greeting}
{job} കഴിഞ്ഞു. 💪 ഇത് തീർത്തതിന് നന്ദി. ഈ അധ്വാനം പ്രധാനമാണ്.
{voice}
{support}',
    '{greeting}

{job} കഴിഞ്ഞു. 💪 ഇത് തീർത്തതിന് നന്ദി. ഈ അധ്വാനം പ്രധാനമാണ്.

{voice}

ഞങ്ങൾ KaaamNow ടീമാണ്. കുഴച്ചാൽ ഞങ്ങൾക്ക് എഴുതൂ. {support}',
    '{greeting}
{job} കഴിഞ്ഞു. ✅ വർക്കറോടൊപ്പം ഇത് നടത്തിയതിന് നന്ദി.
{voice}
{support}',
    '{greeting}

{job} കഴിഞ്ഞു. ✅ വർക്കറോടൊപ്പം ഇത് നടത്തിയതിന് നന്ദി.

{voice}

ഞങ്ങൾ KaaamNow ടീമാണ്. കുഴച്ചാൽ ഞങ്ങൾക്ക് എഴുതൂ. {support}',
    '{greeting}
तुझा {role} खाता {when} ला उघडला. तूच असशील तर परत स्वागत.
{voice}
तू नसशील तर आम्हाला लिही. खाते सुरक्षित करायला मदत करू. {support} 🔐',
    '{greeting}

तुझा {role} खाता {when} ला उघडला. तूच असशील तर परत स्वागत.

{voice}

तू नसशील तर आम्हाला लिही. खाते सुरक्षित करायला मदत करू. {support}',
    '{greeting}
तुझा {role} खाता {when} ला उघडला. तूच असशील तर परत स्वागत. काम आणि वर्कर तिथेच आहेत.
{voice}
तू नसशील तर आम्हाला लिही. खाते सुरक्षित करायला मदत करू. {support} 🔐',
    '{greeting}

तुझा {role} खाता {when} ला उघडला. तूच असशील तर परत स्वागत. काम आणि वर्कर तिथेच आहेत.

{voice}

तू नसशील तर आम्हाला लिही. खाते सुरक्षित करायला मदत करू. {support}',
    '{greeting}
तू {role} म्हणून सामील झाला आहेस. 🚀 तुझ्या लायकीचं काम बघ.
{voice}
{support}',
    '{greeting}

तू {role} म्हणून सामील झाला आहेस. 🚀 तुझ्या लायकीचं काम बघ.

{voice}

आम्ही KaaamNow टीम आहोत. अडकशील तर आम्हाला लिही. {support}',
    '{greeting}
तू {role} म्हणून सामील झाला आहेस. 🚀 काम तयार असेल तर वर्करपर्यंत पोहोचू शकतोस.
{voice}
{support}',
    '{greeting}

तू {role} म्हणून सामील झाला आहेस. 🚀 काम तयार असेल तर वर्करपर्यंत पोहोचू शकतोस.

{voice}

आम्ही KaaamNow टीम आहोत. अडकशील तर आम्हाला लिही. {support}',
    '{greeting}
{job} संपला. 💪 हे पूर्ण केल्याबद्दल धन्यवाद. ही मेहनत महत्त्वाची आहे.
{voice}
{support}',
    '{greeting}

{job} संपला. 💪 हे पूर्ण केल्याबद्दल धन्यवाद. ही मेहनत महत्त्वाची आहे.

{voice}

आम्ही KaaamNow टीम आहोत. अडकशील तर आम्हाला लिही. {support}',
    '{greeting}
{job} संपला. ✅ वर्करसोबत हे चालवल्याबद्दल धन्यवाद.
{voice}
{support}',
    '{greeting}

{job} संपला. ✅ वर्करसोबत हे चालवल्याबद्दल धन्यवाद.

{voice}

आम्ही KaaamNow टीम आहोत. अडकशील तर आम्हाला लिही. {support}',
    '{greeting}
তোমার {role} অ্যাকাউন্ট {when}-এ খুলেছে। তুমিই হলে আবার স্বাগত।
{voice}
তুমি না হলে আমাদের লেখো। অ্যাকাউন্ট সুরক্ষিত করতে সাহায্য করব। {support} 🔐',
    '{greeting}

তোমার {role} অ্যাকাউন্ট {when}-এ খুলেছে। তুমিই হলে আবার স্বাগত।

{voice}

তুমি না হলে আমাদের লেখো। অ্যাকাউন্ট সুরক্ষিত করতে সাহায্য করব। {support}',
    '{greeting}
তোমার {role} অ্যাকাউন্ট {when}-এ খুলেছে। তুমিই হলে আবার স্বাগত। কাজ আর ওয়ার্কার সেখানেই আছে।
{voice}
তুমি না হলে আমাদের লেখো। অ্যাকাউন্ট সুরক্ষিত করতে সাহায্য করব। {support} 🔐',
    '{greeting}

তোমার {role} অ্যাকাউন্ট {when}-এ খুলেছে। তুমিই হলে আবার স্বাগত। কাজ আর ওয়ার্কার সেখানেই আছে।

{voice}

তুমি না হলে আমাদের লেখো। অ্যাকাউন্ট সুরক্ষিত করতে সাহায্য করব। {support}',
    '{greeting}
তুমি {role} হয়ে যুক্ত হয়েছ। 🚀 নিজের মতো কাজ দেখে নাও।
{voice}
{support}',
    '{greeting}

তুমি {role} হয়ে যুক্ত হয়েছ। 🚀 নিজের মতো কাজ দেখে নাও।

{voice}

আমরা KaaamNow টিম। আটকালে আমাদের লেখো। {support}',
    '{greeting}
তুমি {role} হয়ে যুক্ত হয়েছ। 🚀 কাজ তৈরি হলে ওয়ার্কারের কাছে পৌঁছাতে পারবে।
{voice}
{support}',
    '{greeting}

তুমি {role} হয়ে যুক্ত হয়েছ। 🚀 কাজ তৈরি হলে ওয়ার্কারের কাছে পৌঁছাতে পারবে।

{voice}

আমরা KaaamNow টিম। আটকালে আমাদের লেখো। {support}',
    '{greeting}
{job} শেষ। 💪 এটা শেষ করার জন্য ধন্যবাদ। এই পরিশ্রম গুরুত্বপূর্ণ।
{voice}
{support}',
    '{greeting}

{job} শেষ। 💪 এটা শেষ করার জন্য ধন্যবাদ। এই পরিশ্রম গুরুত্বপূর্ণ।

{voice}

আমরা KaaamNow টিম। আটকালে আমাদের লেখো। {support}',
    '{greeting}
{job} শেষ। ✅ ওয়ার্কারের সঙ্গে এটা চালানোর জন্য ধন্যবাদ।
{voice}
{support}',
    '{greeting}

{job} শেষ। ✅ ওয়ার্কারের সঙ্গে এটা চালানোর জন্য ধন্যবাদ।

{voice}

আমরা KaaamNow টিম। আটকালে আমাদের লেখো। {support}',
    '{greeting}
તમારું {role} ખાતું {when} એ ખુલ્યું. તમે જ હો તો પાછા સ્વાગત.
{voice}
તમે ન હો તો અમને લખો. ખાતું સુરક્ષિત કરવામાં મદદ કરીશું. {support} 🔐',
    '{greeting}

તમારું {role} ખાતું {when} એ ખુલ્યું. તમે જ હો તો પાછા સ્વાગત.

{voice}

તમે ન હો તો અમને લખો. ખાતું સુરક્ષિત કરવામાં મદદ કરીશું. {support}',
    '{greeting}
તમારું {role} ખાતું {when} એ ખુલ્યું. તમે જ હો તો પાછા સ્વાગત. કામ અને વર્કર ત્યાં જ છે.
{voice}
તમે ન હો તો અમને લખો. ખાતું સુરક્ષિત કરવામાં મદદ કરીશું. {support} 🔐',
    '{greeting}

તમારું {role} ખાતું {when} એ ખુલ્યું. તમે જ હો તો પાછા સ્વાગત. કામ અને વર્કર ત્યાં જ છે.

{voice}

તમે ન હો તો અમને લખો. ખાતું સુરક્ષિત કરવામાં મદદ કરીશું. {support}',
    '{greeting}
તમે {role} તરીકે જોડાયા છો. 🚀 તમને અનુકૂળ કામ જુઓ.
{voice}
{support}',
    '{greeting}

તમે {role} તરીકે જોડાયા છો. 🚀 તમને અનુકૂળ કામ જુઓ.

{voice}

અમે KaaamNow ટીમ છીએ. અટકો તો અમને લખો. {support}',
    '{greeting}
તમે {role} તરીકે જોડાયા છો. 🚀 કામ તૈયાર હોય તો વર્કર સુધી પહોંચી શકો.
{voice}
{support}',
    '{greeting}

તમે {role} તરીકે જોડાયા છો. 🚀 કામ તૈયાર હોય તો વર્કર સુધી પહોંચી શકો.

{voice}

અમે KaaamNow ટીમ છીએ. અટકો તો અમને લખો. {support}',
    '{greeting}
{job} પૂરું થયું. 💪 આ પૂરું કરવા બદલ આભાર. આ મહેનત મહત્વની છે.
{voice}
{support}',
    '{greeting}

{job} પૂરું થયું. 💪 આ પૂરું કરવા બદલ આભાર. આ મહેનત મહત્વની છે.

{voice}

અમે KaaamNow ટીમ છીએ. અટકો તો અમને લખો. {support}',
    '{greeting}
{job} પૂરું થયું. ✅ વર્કર સાથે આ ચલાવવા બદલ આભાર.
{voice}
{support}',
    '{greeting}

{job} પૂરું થયું. ✅ વર્કર સાથે આ ચલાવવા બદલ આભાર.

{voice}

અમે KaaamNow ટીમ છીએ. અટકો તો અમને લખો. {support}',
    '{greeting}
ਤੁਹਾਡਾ {role} ਖਾਤਾ {when} ਤੇ ਖੁਲ੍ਹਿਆ। ਜੇ ਤੁਸੀਂ ਹੀ ਸੀ ਤਾਂ ਮੁੜ ਜੀ ਆਇਆਂ ਨੂੰ।
{voice}
ਜੇ ਤੁਸੀਂ ਨਹੀਂ ਸੀ ਤਾਂ ਸਾਨੂੰ ਲਿਖੋ। ਖਾਤਾ ਸੁਰੱਖਿਅਤ ਕਰਨ ਵਿੱਚ ਮਦਦ ਕਰਾਂਗੇ। {support} 🔐',
    '{greeting}

ਤੁਹਾਡਾ {role} ਖਾਤਾ {when} ਤੇ ਖੁਲ੍ਹਿਆ। ਜੇ ਤੁਸੀਂ ਹੀ ਸੀ ਤਾਂ ਮੁੜ ਜੀ ਆਇਆਂ ਨੂੰ।

{voice}

ਜੇ ਤੁਸੀਂ ਨਹੀਂ ਸੀ ਤਾਂ ਸਾਨੂੰ ਲਿਖੋ। ਖਾਤਾ ਸੁਰੱਖਿਅਤ ਕਰਨ ਵਿੱਚ ਮਦਦ ਕਰਾਂਗੇ। {support}',
    '{greeting}
ਤੁਹਾਡਾ {role} ਖਾਤਾ {when} ਤੇ ਖੁਲ੍ਹਿਆ। ਜੇ ਤੁਸੀਂ ਹੀ ਸੀ ਤਾਂ ਮੁੜ ਜੀ ਆਇਆਂ ਨੂੰ। ਕੰਮ ਅਤੇ ਵਰਕਰ ਉੱਥੇ ਹੀ ਹਨ।
{voice}
ਜੇ ਤੁਸੀਂ ਨਹੀਂ ਸੀ ਤਾਂ ਸਾਨੂੰ ਲਿਖੋ। ਖਾਤਾ ਸੁਰੱਖਿਅਤ ਕਰਨ ਵਿੱਚ ਮਦਦ ਕਰਾਂਗੇ। {support} 🔐',
    '{greeting}

ਤੁਹਾਡਾ {role} ਖਾਤਾ {when} ਤੇ ਖੁਲ੍ਹਿਆ। ਜੇ ਤੁਸੀਂ ਹੀ ਸੀ ਤਾਂ ਮੁੜ ਜੀ ਆਇਆਂ ਨੂੰ। ਕੰਮ ਅਤੇ ਵਰਕਰ ਉੱਥੇ ਹੀ ਹਨ।

{voice}

ਜੇ ਤੁਸੀਂ ਨਹੀਂ ਸੀ ਤਾਂ ਸਾਨੂੰ ਲਿਖੋ। ਖਾਤਾ ਸੁਰੱਖਿਅਤ ਕਰਨ ਵਿੱਚ ਮਦਦ ਕਰਾਂਗੇ। {support}',
    '{greeting}
ਤੁਸੀਂ {role} ਬਣ ਕੇ ਜੁੜੇ ਹੋ। 🚀 ਆਪਣੇ ਵਰਗਾ ਕੰਮ ਵੇਖੋ।
{voice}
{support}',
    '{greeting}

ਤੁਸੀਂ {role} ਬਣ ਕੇ ਜੁੜੇ ਹੋ। 🚀 ਆਪਣੇ ਵਰਗਾ ਕੰਮ ਵੇਖੋ।

{voice}

ਅਸੀਂ KaaamNow ਟੀਮ ਹਾਂ। ਫਸੋ ਤਾਂ ਸਾਨੂੰ ਲਿਖੋ। {support}',
    '{greeting}
ਤੁਸੀਂ {role} ਬਣ ਕੇ ਜੁੜੇ ਹੋ। 🚀 ਕੰਮ ਤਿਆਰ ਹੋਵੇ ਤਾਂ ਵਰਕਰ ਤੱਕ ਪਹੁੰਚ ਸਕਦੇ ਹੋ।
{voice}
{support}',
    '{greeting}

ਤੁਸੀਂ {role} ਬਣ ਕੇ ਜੁੜੇ ਹੋ। 🚀 ਕੰਮ ਤਿਆਰ ਹੋਵੇ ਤਾਂ ਵਰਕਰ ਤੱਕ ਪਹੁੰਚ ਸਕਦੇ ਹੋ।

{voice}

ਅਸੀਂ KaaamNow ਟੀਮ ਹਾਂ। ਫਸੋ ਤਾਂ ਸਾਨੂੰ ਲਿਖੋ। {support}',
    '{greeting}
{job} ਮੁੱਕ ਗਿਆ। 💪 ਇਹ ਪੂਰਾ ਕਰਨ ਲਈ ਧੰਨਵਾਦ। ਇਹ ਮਿਹਨਤ ਮਹੱਤਵਪੂਰਨ ਹੈ।
{voice}
{support}',
    '{greeting}

{job} ਮੁੱਕ ਗਿਆ। 💪 ਇਹ ਪੂਰਾ ਕਰਨ ਲਈ ਧੰਨਵਾਦ। ਇਹ ਮਿਹਨਤ ਮਹੱਤਵਪੂਰਨ ਹੈ।

{voice}

ਅਸੀਂ KaaamNow ਟੀਮ ਹਾਂ। ਫਸੋ ਤਾਂ ਸਾਨੂੰ ਲਿਖੋ। {support}',
    '{greeting}
{job} ਮੁੱਕ ਗਿਆ। ✅ ਵਰਕਰ ਨਾਲ ਇਹ ਚਲਾਉਣ ਲਈ ਧੰਨਵਾਦ।
{voice}
{support}',
    '{greeting}

{job} ਮੁੱਕ ਗਿਆ। ✅ ਵਰਕਰ ਨਾਲ ਇਹ ਚਲਾਉਣ ਲਈ ਧੰਨਵਾਦ।

{voice}

ਅਸੀਂ KaaamNow ਟੀਮ ਹਾਂ। ਫਸੋ ਤਾਂ ਸਾਨੂੰ ਲਿਖੋ। {support}',
    '{greeting}
ତୁମର {role} ଖାତା {when}ରେ ଖୋଲିଲା। ତୁମେ ହେଲେ ପୁଣି ସ୍ୱାଗତ।
{voice}
ତୁମେ ନୁହଁ କହିଲେ ଆମକୁ ଲେଖ। ଖାତା ସୁରକ୍ଷିତ କରିବାରେ ସାହାଯ୍ୟ କରିବୁ। {support} 🔐',
    '{greeting}

ତୁମର {role} ଖାତା {when}ରେ ଖୋଲିଲା। ତୁମେ ହେଲେ ପୁଣି ସ୍ୱାଗତ।

{voice}

ତୁମେ ନୁହଁ କହିଲେ ଆମକୁ ଲେଖ। ଖାତା ସୁରକ୍ଷିତ କରିବାରେ ସାହାଯ୍ୟ କରିବୁ। {support}',
    '{greeting}
ତୁମର {role} ଖାତା {when}ରେ ଖୋଲିଲା। ତୁମେ ହେଲେ ପୁଣି ସ୍ୱାଗତ। କାମ ଓ ୱର୍କର ସେଠି ଅଛନ୍ତି।
{voice}
ତୁମେ ନୁହଁ କହିଲେ ଆମକୁ ଲେଖ। ଖାତା ସୁରକ୍ଷିତ କରିବାରେ ସାହାଯ୍ୟ କରିବୁ। {support} 🔐',
    '{greeting}

ତୁମର {role} ଖାତା {when}ରେ ଖୋଲିଲା। ତୁମେ ହେଲେ ପୁଣି ସ୍ୱାଗତ। କାମ ଓ ୱର୍କର ସେଠି ଅଛନ୍ତି।

{voice}

ତୁମେ ନୁହଁ କହିଲେ ଆମକୁ ଲେଖ। ଖାତା ସୁରକ୍ଷିତ କରିବାରେ ସାହାଯ୍ୟ କରିବୁ। {support}',
    '{greeting}
ତୁମେ {role} ହୋଇ ଯୋଗ ଦେଲ। 🚀 ନିଜ ପାଇଁ କାମ ଦେଖ।
{voice}
{support}',
    '{greeting}

ତୁମେ {role} ହୋଇ ଯୋଗ ଦେଲ। 🚀 ନିଜ ପାଇଁ କାମ ଦେଖ।

{voice}

ଆମେ KaaamNow ଟିମ। ଅଟକିଲେ ଆମକୁ ଲେଖ। {support}',
    '{greeting}
ତୁମେ {role} ହୋଇ ଯୋଗ ଦେଲ। 🚀 କାମ ତିଆରି ହେଲେ ୱର୍କର ପାଖକୁ ଯାଇପାରିବ।
{voice}
{support}',
    '{greeting}

ତୁମେ {role} ହୋଇ ଯୋଗ ଦେଲ। 🚀 କାମ ତିଆରି ହେଲେ ୱର୍କର ପାଖକୁ ଯାଇପାରିବ।

{voice}

ଆମେ KaaamNow ଟିମ। ଅଟକିଲେ ଆମକୁ ଲେଖ। {support}',
    '{greeting}
{job} ସରିଗଲା। 💪 ଏହା ସାରିଥିବାରୁ ଧନ୍ୟବାଦ। ଏହି ପରିଶ୍ରମ ଜରୁରୀ।
{voice}
{support}',
    '{greeting}

{job} ସରିଗଲା। 💪 ଏହା ସାରିଥିବାରୁ ଧନ୍ୟବାଦ। ଏହି ପରିଶ୍ରମ ଜରୁରୀ।

{voice}

ଆମେ KaaamNow ଟିମ। ଅଟକିଲେ ଆମକୁ ଲେଖ। {support}',
    '{greeting}
{job} ସରିଗଲା। ✅ ୱର୍କର ସହ ଏହା ଚଳେଇଥିବାରୁ ଧନ୍ୟବାଦ।
{voice}
{support}',
    '{greeting}

{job} ସରିଗଲା। ✅ ୱର୍କର ସହ ଏହା ଚଳେଇଥିବାରୁ ଧନ୍ୟବାଦ।

{voice}

ଆମେ KaaamNow ଟିମ। ଅଟକିଲେ ଆମକୁ ଲେଖ। {support}',
    '{greeting}
تمہارا {role} اکاؤنٹ {when} پر کھلا۔ اگر تم ہی تھے تو واپسی مبارک۔
{voice}
اگر تم نہیں تھے تو ہمیں لکھو۔ اکاؤنٹ محفوظ کرنے میں مدد کریں گے۔ {support} 🔐',
    '{greeting}

تمہارا {role} اکاؤنٹ {when} پر کھلا۔ اگر تم ہی تھے تو واپسی مبارک۔

{voice}

اگر تم نہیں تھے تو ہمیں لکھو۔ اکاؤنٹ محفوظ کرنے میں مدد کریں گے۔ {support}',
    '{greeting}
تمہارا {role} اکاؤنٹ {when} پر کھلا۔ اگر تم ہی تھے تو واپسی مبارک۔ کام اور ورکر وہیں ہیں۔
{voice}
اگر تم نہیں تھے تو ہمیں لکھو۔ اکاؤنٹ محفوظ کرنے میں مدد کریں گے۔ {support} 🔐',
    '{greeting}

تمہارا {role} اکاؤنٹ {when} پر کھلا۔ اگر تم ہی تھے تو واپسی مبارک۔ کام اور ورکر وہیں ہیں۔

{voice}

اگر تم نہیں تھے تو ہمیں لکھو۔ اکاؤنٹ محفوظ کرنے میں مدد کریں گے۔ {support}',
    '{greeting}
تم {role} بن کر شامل ہوئے۔ 🚀 اپنے لائق کام دیکھو۔
{voice}
{support}',
    '{greeting}

تم {role} بن کر شامل ہوئے۔ 🚀 اپنے لائق کام دیکھو۔

{voice}

ہم KaaamNow ٹیم ہیں۔ اٹکو تو ہمیں لکھو۔ {support}',
    '{greeting}
تم {role} بن کر شامل ہوئے۔ 🚀 کام تیار ہو تو ورکر تک پہنچ سکتے ہو۔
{voice}
{support}',
    '{greeting}

تم {role} بن کر شامل ہوئے۔ 🚀 کام تیار ہو تو ورکر تک پہنچ سکتے ہو۔

{voice}

ہم KaaamNow ٹیم ہیں۔ اٹکو تو ہمیں لکھو۔ {support}',
    '{greeting}
{job} مکمل ہو گیا۔ 💪 اسے ختم کرنے کا شکریہ۔ یہ محنت اہم ہے۔
{voice}
{support}',
    '{greeting}

{job} مکمل ہو گیا۔ 💪 اسے ختم کرنے کا شکریہ۔ یہ محنت اہم ہے۔

{voice}

ہم KaaamNow ٹیم ہیں۔ اٹکو تو ہمیں لکھو۔ {support}',
    '{greeting}
{job} مکمل ہو گیا۔ ✅ ورکر کے ساتھ اسے چلانے کا شکریہ۔
{voice}
{support}',
    '{greeting}

{job} مکمل ہو گیا۔ ✅ ورکر کے ساتھ اسے چلانے کا شکریہ۔

{voice}

ہم KaaamNow ٹیم ہیں۔ اٹکو تو ہمیں لکھو۔ {support}'
      )
);

INSERT INTO customer_messages (event, language_code, channel, audience, subject, body)
SELECT seed.event::varchar, seed.language_code::varchar, seed.channel::varchar,
       seed.audience::varchar, seed.subject::varchar, seed.body
FROM (VALUES
('account_approved', 'en', 'whatsapp', 'worker', '✅ YOU''RE APPROVED!', '{greeting}
{hype}
Admin said YES. Your {role} account is approved. ✅
Work can find you now.
Stuck? {support}
{voice}
{closer}'),
('account_approved', 'en', 'email', 'worker', '✅ {name}, YOU''RE OFFICIALLY APPROVED!', '{greeting}

{hype}

An admin just approved your {role} account. That''s a real yes. ✅

You''re verified on KaaamNow. Work can find you now, and you can go find it too.

If this looks wrong, write to {support}.

{voice}

{closer}

Lots of loveeeeee,
Team KaaamNow ❤️'),
('account_approved', 'en', 'whatsapp', 'business', '✅ Account APPROVED!', '{greeting}
{hype}
Admin said YES. Your {role} account is approved. ✅
Workers can see you now.
Stuck? {support}
{voice}
{closer}'),
('account_approved', 'en', 'email', 'business', '✅ {name}, your business is APPROVED!', '{greeting}

{hype}

An admin just approved your {role} account. That''s a real yes. ✅

You''re verified on KaaamNow. Workers can see you, and the work can start moving.

If this looks wrong, write to {support}.

{voice}

{closer}

Lots of loveeeeee,
Team KaaamNow ❤️'),
('account_approved', 'hi', 'whatsapp', 'worker', '✅ तुम अप्रूव हो!', '{greeting}
{hype}
एडमिन ने हाँ बोल दिया। तुम्हारा {role} अकाउंट अप्रूव है। ✅
अब काम तुम्हें ढूंढ सकता है।
अटको तो {support}
{voice}
{closer}'),
('account_approved', 'hi', 'email', 'worker', '✅ {name}, तुम आधिकारिक तौर पर अप्रूव हो!', '{greeting}

{hype}

एडमिन ने अभी तुम्हारा {role} अकाउंट अप्रूव किया। यह असली हाँ है। ✅

तुम KaaamNow पर वेरिफाइड हो। काम तुम्हें ढूंढ सकता है, और तुम भी काम ढूंढ सकते हो।

गलत लगे तो {support} को लिखो।

{voice}

{closer}

प्यार सहित,
टीम KaaamNow ❤️'),
('account_approved', 'hi', 'whatsapp', 'business', '✅ अकाउंट अप्रूव!', '{greeting}
{hype}
एडमिन ने हाँ बोल दिया। तुम्हारा {role} अकाउंट अप्रूव है। ✅
अब वर्कर तुम्हें देख सकते हैं।
अटको तो {support}
{voice}
{closer}'),
('account_approved', 'hi', 'email', 'business', '✅ {name}, तुम्हारा बिज़नेस अप्रूव है!', '{greeting}

{hype}

एडमिन ने अभी तुम्हारा {role} अकाउंट अप्रूव किया। यह असली हाँ है। ✅

तुम KaaamNow पर वेरिफाइड हो। वर्कर तुम्हें देख सकते हैं, और काम आगे बढ़ सकता है।

गलत लगे तो {support} को लिखो।

{voice}

{closer}

प्यार सहित,
टीम KaaamNow ❤️'),
('account_approved', 'ta', 'whatsapp', 'worker', '✅ அக்கவுண்ட் அப்ரூவ்!', '{greeting}
{hype}
அட்மின் ஆமாம் சொன்னாங்க. உங்க {role} அக்கவுண்ட் அப்ரூவ். ✅
இப்போ வேலை உங்களை தேடலாம்.
சிக்கினா {support}
{voice}
{closer}'),
('account_approved', 'ta', 'email', 'worker', '✅ {name}, அக்கவுண்ட் அப்ரூவ் ஆச்சு!', '{greeting}

{hype}

அட்மின் உங்க {role} அக்கவுண்ட்டை அப்ரூவ் பண்ணிட்டாங்க. இது உண்மையான ஆமாம். ✅

நீங்க KaaamNowல வெரிபை ஆகிட்டீங்க. வேலை உங்களை தேடலாம், நீங்களும் வேலை பார்க்கலாம்.

தவறா தெரிஞ்சா {support}க்கு எழுதுங்க.

{voice}

{closer}

அன்புடன்,
KaaamNow குழு ❤️'),
('account_approved', 'ta', 'whatsapp', 'business', '✅ அக்கவுண்ட் அப்ரூவ்!', '{greeting}
{hype}
அட்மின் ஆமாம் சொன்னாங்க. உங்க {role} அக்கவுண்ட் அப்ரூவ். ✅
இப்போ வொர்க்கர் உங்களை பார்க்கலாம்.
சிக்கினா {support}
{voice}
{closer}'),
('account_approved', 'ta', 'email', 'business', '✅ {name}, பிஸினஸ் அப்ரூவ் ஆச்சு!', '{greeting}

{hype}

அட்மின் உங்க {role} அக்கவுண்ட்டை அப்ரூவ் பண்ணிட்டாங்க. இது உண்மையான ஆமாம். ✅

நீங்க KaaamNowல வெரிபை ஆகிட்டீங்க. வொர்க்கர் உங்களை பார்க்கலாம், வேலையும் நகரலாம்.

தவறா தெரிஞ்சா {support}க்கு எழுதுங்க.

{voice}

{closer}

அன்புடன்,
KaaamNow குழு ❤️'),
('account_approved', 'te', 'whatsapp', 'worker', '✅ అకౌంట్ అప్రూవ్!', '{greeting}
{hype}
అడ్మిన్ అవునన్నారు. మీ {role} అకౌంట్ అప్రూవ్. ✅
ఇప్పుడు పని మిమ్మల్ని వెతకొచ్చు.
ఇరుక్కుంటే {support}
{voice}
{closer}'),
('account_approved', 'te', 'email', 'worker', '✅ {name}, అకౌంట్ అప్రూవ్ అయింది!', '{greeting}

{hype}

అడ్మిన్ ఇప్పుడే మీ {role} అకౌంట్‌ను అప్రూవ్ చేశారు. ఇది నిజమైన అవును. ✅

మీరు KaaamNowలో వెరిఫై అయ్యారు. పని మిమ్మల్ని వెతకొచ్చు, మీరూ పని చూడొచ్చు.

తప్పుగా అనిపిస్తే {support}కి రాయండి.

{voice}

{closer}

ప్రేమతో,
KaaamNow బృందం ❤️'),
('account_approved', 'te', 'whatsapp', 'business', '✅ అకౌంట్ అప్రూవ్!', '{greeting}
{hype}
అడ్మిన్ అవునన్నారు. మీ {role} అకౌంట్ అప్రూవ్. ✅
ఇప్పుడు వర్కర్లు మిమ్మల్ని చూడొచ్చు.
ఇరుక్కుంటే {support}
{voice}
{closer}'),
('account_approved', 'te', 'email', 'business', '✅ {name}, బిజినెస్ అప్రూవ్ అయింది!', '{greeting}

{hype}

అడ్మిన్ ఇప్పుడే మీ {role} అకౌంట్‌ను అప్రూవ్ చేశారు. ఇది నిజమైన అవును. ✅

మీరు KaaamNowలో వెరిఫై అయ్యారు. వర్కర్లు మిమ్మల్ని చూడొచ్చు, పని ముందుకు వెళ్లొచ్చు.

తప్పుగా అనిపిస్తే {support}కి రాయండి.

{voice}

{closer}

ప్రేమతో,
KaaamNow బృందం ❤️'),
('account_approved', 'kn', 'whatsapp', 'worker', '✅ ಖಾತೆ ಅಪ್ರೂವ್!', '{greeting}
{hype}
ಅಡ್ಮಿನ್ ಹೌದು ಅಂದ್ರು. ನಿಮ್ಮ {role} ಖಾತೆ ಅಪ್ರೂವ್. ✅
ಈಗ ಕೆಲಸ ನಿಮ್ಮನ್ನು ಹುಡುಕಬಹುದು.
ಸಿಕ್ಕಿದರೆ {support}
{voice}
{closer}'),
('account_approved', 'kn', 'email', 'worker', '✅ {name}, ಖಾತೆ ಅಪ್ರೂವ್ ಆಯ್ತು!', '{greeting}

{hype}

ಅಡ್ಮಿನ್ ಈಗಷ್ಟೇ ನಿಮ್ಮ {role} ಖಾತೆಯನ್ನು ಅಪ್ರೂವ್ ಮಾಡಿದ್ರು. ಇದು ನಿಜವಾದ ಹೌದು. ✅

ನೀವು KaaamNowನಲ್ಲಿ ವೆರಿಫೈ ಆಗಿದ್ದೀರಿ. ಕೆಲಸ ನಿಮ್ಮನ್ನು ಹುಡುಕಬಹುದು, ನೀವೂ ಕೆಲಸ ನೋಡಬಹುದು.

ತಪ್ಪು ಅನಿಸಿದರೆ {support}ಗೆ ಬರೆಯಿರಿ.

{voice}

{closer}

ಪ್ರೀತಿಯಿಂದ,
KaaamNow ತಂಡ ❤️'),
('account_approved', 'kn', 'whatsapp', 'business', '✅ ಖಾತೆ ಅಪ್ರೂವ್!', '{greeting}
{hype}
ಅಡ್ಮಿನ್ ಹೌದು ಅಂದ್ರು. ನಿಮ್ಮ {role} ಖಾತೆ ಅಪ್ರೂವ್. ✅
ಈಗ ವರ್ಕರ್ ನಿಮ್ಮನ್ನು ನೋಡಬಹುದು.
ಸಿಕ್ಕಿದರೆ {support}
{voice}
{closer}'),
('account_approved', 'kn', 'email', 'business', '✅ {name}, ಬಿಸಿನೆಸ್ ಅಪ್ರೂವ್ ಆಯ್ತು!', '{greeting}

{hype}

ಅಡ್ಮಿನ್ ಈಗಷ್ಟೇ ನಿಮ್ಮ {role} ಖಾತೆಯನ್ನು ಅಪ್ರೂವ್ ಮಾಡಿದ್ರು. ಇದು ನಿಜವಾದ ಹೌದು. ✅

ನೀವು KaaamNowನಲ್ಲಿ ವೆರಿಫೈ ಆಗಿದ್ದೀರಿ. ವರ್ಕರ್ ನಿಮ್ಮನ್ನು ನೋಡಬಹುದು, ಕೆಲಸ ಮುಂದೆ ಹೋಗಬಹುದು.

ತಪ್ಪು ಅನಿಸಿದರೆ {support}ಗೆ ಬರೆಯಿರಿ.

{voice}

{closer}

ಪ್ರೀತಿಯಿಂದ,
KaaamNow ತಂಡ ❤️'),
('account_approved', 'ml', 'whatsapp', 'worker', '✅ അക്കൗണ്ട് അപ്രൂവ്!', '{greeting}
{hype}
അഡ്മിൻ അതെ എന്നു പറഞ്ഞു. നിങ്ങളുടെ {role} അക്കൗണ്ട് അപ്രൂവ്. ✅
ഇനി ജോലി നിങ്ങളെ തിരയാം.
കുഴഞ്ഞാൽ {support}
{voice}
{closer}'),
('account_approved', 'ml', 'email', 'worker', '✅ {name}, അക്കൗണ്ട് അപ്രൂവ് ആയി!', '{greeting}

{hype}

അഡ്മിൻ ഇപ്പോൾ നിങ്ങളുടെ {role} അക്കൗണ്ട് അപ്രൂവ് ചെയ്തു. ഇത് ശരിക്കുമുള്ള അതെ ആണ്. ✅

നിങ്ങൾ KaaamNowൽ വെരിഫൈ ആയി. ജോലി നിങ്ങളെ തിരയാം, നിങ്ങൾക്കും ജോലി നോക്കാം.

തെറ്റാണെന്ന് തോന്നിയാൽ {support}ന് എഴുതുക.

{voice}

{closer}

സ്നേഹത്തോടെ,
KaaamNow ടീം ❤️'),
('account_approved', 'ml', 'whatsapp', 'business', '✅ അക്കൗണ്ട് അപ്രൂവ്!', '{greeting}
{hype}
അഡ്മിൻ അതെ എന്നു പറഞ്ഞു. നിങ്ങളുടെ {role} അക്കൗണ്ട് അപ്രൂവ്. ✅
ഇനി വർക്കർമാർ നിങ്ങളെ കാണാം.
കുഴഞ്ഞാൽ {support}
{voice}
{closer}'),
('account_approved', 'ml', 'email', 'business', '✅ {name}, ബിസിനസ് അപ്രൂവ് ആയി!', '{greeting}

{hype}

അഡ്മിൻ ഇപ്പോൾ നിങ്ങളുടെ {role} അക്കൗണ്ട് അപ്രൂവ് ചെയ്തു. ഇത് ശരിക്കുമുള്ള അതെ ആണ്. ✅

നിങ്ങൾ KaaamNowൽ വെരിഫൈ ആയി. വർക്കർമാർ നിങ്ങളെ കാണാം, ജോലി മുന്നോട്ട് പോകാം.

തെറ്റാണെന്ന് തോന്നിയാൽ {support}ന് എഴുതുക.

{voice}

{closer}

സ്നേഹത്തോടെ,
KaaamNow ടീം ❤️'),
('account_approved', 'mr', 'whatsapp', 'worker', '✅ अकाउंट अप्रूव्ह!', '{greeting}
{hype}
अॅडमिनने हो म्हटलं. तुझा {role} अकाउंट अप्रूव्ह आहे. ✅
आता काम तुला शोधू शकतं.
अडकलंस तर {support}
{voice}
{closer}'),
('account_approved', 'mr', 'email', 'worker', '✅ {name}, अकाउंट अप्रूव्ह झालं!', '{greeting}

{hype}

अॅडमिनने आत्ताच तुझा {role} अकाउंट अप्रूव्ह केला. हे खरं हो आहे. ✅

तू KaaamNow वर व्हेरिफाइड आहेस. काम तुला शोधू शकतं, आणि तूही काम शोधू शकतोस.

चुकलं वाटलं तर {support} ला लिही.

{voice}

{closer}

प्रेमाने,
टीम KaaamNow ❤️'),
('account_approved', 'mr', 'whatsapp', 'business', '✅ अकाउंट अप्रूव्ह!', '{greeting}
{hype}
अॅडमिनने हो म्हटलं. तुझा {role} अकाउंट अप्रूव्ह आहे. ✅
आता वर्कर तुला पाहू शकतात.
अडकलंस तर {support}
{voice}
{closer}'),
('account_approved', 'mr', 'email', 'business', '✅ {name}, बिझनेस अप्रूव्ह झालं!', '{greeting}

{hype}

अॅडमिनने आत्ताच तुझा {role} अकाउंट अप्रूव्ह केला. हे खरं हो आहे. ✅

तू KaaamNow वर व्हेरिफाइड आहेस. वर्कर तुला पाहू शकतात, आणि काम पुढे जाऊ शकतं.

चुकलं वाटलं तर {support} ला लिही.

{voice}

{closer}

प्रेमाने,
टीम KaaamNow ❤️'),
('account_approved', 'bn', 'whatsapp', 'worker', '✅ অ্যাকাউন্ট অ্যাপ্রুভ!', '{greeting}
{hype}
অ্যাডমিন হ্যাঁ বলেছেন। তোমার {role} অ্যাকাউন্ট অ্যাপ্রুভ। ✅
এখন কাজ তোমাকে খুঁজতে পারে।
আটকালে {support}
{voice}
{closer}'),
('account_approved', 'bn', 'email', 'worker', '✅ {name}, অ্যাকাউন্ট অ্যাপ্রুভ হয়ে গেছে!', '{greeting}

{hype}

অ্যাডমিন এইমাত্র তোমার {role} অ্যাকাউন্ট অ্যাপ্রুভ করেছেন। এটা সত্যিকারের হ্যাঁ। ✅

তুমি KaaamNow-তে ভেরিফাইড। কাজ তোমাকে খুঁজতে পারে, তুমিও কাজ খুঁজতে পারো।

ভুল লাগলে {support}-কে লিখো।

{voice}

{closer}

ভালোবেসে,
টিম KaaamNow ❤️'),
('account_approved', 'bn', 'whatsapp', 'business', '✅ অ্যাকাউন্ট অ্যাপ্রুভ!', '{greeting}
{hype}
অ্যাডমিন হ্যাঁ বলেছেন। তোমার {role} অ্যাকাউন্ট অ্যাপ্রুভ। ✅
এখন ওয়ার্কার তোমাকে দেখতে পারে।
আটকালে {support}
{voice}
{closer}'),
('account_approved', 'bn', 'email', 'business', '✅ {name}, বিজনেস অ্যাপ্রুভ হয়ে গেছে!', '{greeting}

{hype}

অ্যাডমিন এইমাত্র তোমার {role} অ্যাকাউন্ট অ্যাপ্রুভ করেছেন। এটা সত্যিকারের হ্যাঁ। ✅

তুমি KaaamNow-তে ভেরিফাইড। ওয়ার্কার তোমাকে দেখতে পারে, আর কাজ এগোতে পারে।

ভুল লাগলে {support}-কে লিখো।

{voice}

{closer}

ভালোবেসে,
টিম KaaamNow ❤️'),
('account_approved', 'gu', 'whatsapp', 'worker', '✅ એકાઉન્ટ અપ્રૂવ!', '{greeting}
{hype}
એડમિને હા કહી. તમારું {role} એકાઉન્ટ અપ્રૂવ છે. ✅
હવે કામ તમને શોધી શકે.
અટકો તો {support}
{voice}
{closer}'),
('account_approved', 'gu', 'email', 'worker', '✅ {name}, એકાઉન્ટ અપ્રૂવ થઈ ગયું!', '{greeting}

{hype}

એડમિને હમણાં તમારું {role} એકાઉન્ટ અપ્રૂવ કર્યું. આ સાચી હા છે. ✅

તમે KaaamNow પર વેરિફાઇડ છો. કામ તમને શોધી શકે, અને તમે પણ કામ શોધી શકો.

ખોટું લાગે તો {support} ને લખો.

{voice}

{closer}

પ્રેમથી,
ટીમ KaaamNow ❤️'),
('account_approved', 'gu', 'whatsapp', 'business', '✅ એકાઉન્ટ અપ્રૂવ!', '{greeting}
{hype}
એડમિને હા કહી. તમારું {role} એકાઉન્ટ અપ્રૂવ છે. ✅
હવે વર્કર તમને જોઈ શકે.
અટકો તો {support}
{voice}
{closer}'),
('account_approved', 'gu', 'email', 'business', '✅ {name}, બિઝનેસ અપ્રૂવ થઈ ગયો!', '{greeting}

{hype}

એડમિને હમણાં તમારું {role} એકાઉન્ટ અપ્રૂવ કર્યું. આ સાચી હા છે. ✅

તમે KaaamNow પર વેરિફાઇડ છો. વર્કર તમને જોઈ શકે, અને કામ આગળ વધી શકે.

ખોટું લાગે તો {support} ને લખો.

{voice}

{closer}

પ્રેમથી,
ટીમ KaaamNow ❤️'),
('account_approved', 'pa', 'whatsapp', 'worker', '✅ ਅਕਾਊਂਟ ਅਪਰੂਵ!', '{greeting}
{hype}
ਐਡਮਿਨ ਨੇ ਹਾਂ ਕਿਹਾ। ਤੁਹਾਡਾ {role} ਅਕਾਊਂਟ ਅਪਰੂਵ ਹੈ। ✅
ਹੁਣ ਕੰਮ ਤੁਹਾਨੂੰ ਲੱਭ ਸਕਦਾ ਹੈ।
ਅਟਕੋ ਤਾਂ {support}
{voice}
{closer}'),
('account_approved', 'pa', 'email', 'worker', '✅ {name}, ਅਕਾਊਂਟ ਅਪਰੂਵ ਹੋ ਗਿਆ!', '{greeting}

{hype}

ਐਡਮਿਨ ਨੇ ਹੁਣੇ ਤੁਹਾਡਾ {role} ਅਕਾਊਂਟ ਅਪਰੂਵ ਕੀਤਾ। ਇਹ ਸੱਚੀ ਹਾਂ ਹੈ। ✅

ਤੁਸੀਂ KaaamNow ਤੇ ਵੈਰੀਫਾਈਡ ਹੋ। ਕੰਮ ਤੁਹਾਨੂੰ ਲੱਭ ਸਕਦਾ ਹੈ, ਅਤੇ ਤੁਸੀਂ ਵੀ ਕੰਮ ਲੱਭ ਸਕਦੇ ਹੋ।

ਗਲਤ ਲੱਗੇ ਤਾਂ {support} ਨੂੰ ਲਿਖੋ।

{voice}

{closer}

ਪਿਆਰ ਸਹਿਤ,
ਟੀਮ KaaamNow ❤️'),
('account_approved', 'pa', 'whatsapp', 'business', '✅ ਅਕਾਊਂਟ ਅਪਰੂਵ!', '{greeting}
{hype}
ਐਡਮਿਨ ਨੇ ਹਾਂ ਕਿਹਾ। ਤੁਹਾਡਾ {role} ਅਕਾਊਂਟ ਅਪਰੂਵ ਹੈ। ✅
ਹੁਣ ਵਰਕਰ ਤੁਹਾਨੂੰ ਵੇਖ ਸਕਦੇ ਹਨ।
ਅਟਕੋ ਤਾਂ {support}
{voice}
{closer}'),
('account_approved', 'pa', 'email', 'business', '✅ {name}, ਬਿਜ਼ਨਸ ਅਪਰੂਵ ਹੋ ਗਿਆ!', '{greeting}

{hype}

ਐਡਮਿਨ ਨੇ ਹੁਣੇ ਤੁਹਾਡਾ {role} ਅਕਾਊਂਟ ਅਪਰੂਵ ਕੀਤਾ। ਇਹ ਸੱਚੀ ਹਾਂ ਹੈ। ✅

ਤੁਸੀਂ KaaamNow ਤੇ ਵੈਰੀਫਾਈਡ ਹੋ। ਵਰਕਰ ਤੁਹਾਨੂੰ ਵੇਖ ਸਕਦੇ ਹਨ, ਅਤੇ ਕੰਮ ਅੱਗੇ ਵਧ ਸਕਦਾ ਹੈ।

ਗਲਤ ਲੱਗੇ ਤਾਂ {support} ਨੂੰ ਲਿਖੋ।

{voice}

{closer}

ਪਿਆਰ ਸਹਿਤ,
ਟੀਮ KaaamNow ❤️'),
('account_approved', 'or', 'whatsapp', 'worker', '✅ ଆକାଉଣ୍ଟ ଅପ୍ରୁଭ!', '{greeting}
{hype}
ଆଡମିନ ହଁ କହିଲେ। ତୁମ {role} ଆକାଉଣ୍ଟ ଅପ୍ରୁଭ। ✅
ଏବେ କାମ ତୁମକୁ ଖୋଜିପାରିବ।
ଅଟକିଲେ {support}
{voice}
{closer}'),
('account_approved', 'or', 'email', 'worker', '✅ {name}, ଆକାଉଣ୍ଟ ଅପ୍ରୁଭ ହୋଇଗଲା!', '{greeting}

{hype}

ଆଡମିନ ଏବେ ତୁମ {role} ଆକାଉଣ୍ଟ ଅପ୍ରୁଭ କଲେ। ଏହା ସତ ହଁ। ✅

ତୁମେ KaaamNowରେ ଭେରିଫାଏଡ। କାମ ତୁମକୁ ଖୋଜିପାରିବ, ଆଉ ତୁମେ ମଧ୍ୟ କାମ ଖୋଜିପାରିବ।

ଭୁଲ ଲାଗିଲେ {support}କୁ ଲେଖ।

{voice}

{closer}

ଭଲପାଇ,
ଟିମ KaaamNow ❤️'),
('account_approved', 'or', 'whatsapp', 'business', '✅ ଆକାଉଣ୍ଟ ଅପ୍ରୁଭ!', '{greeting}
{hype}
ଆଡମିନ ହଁ କହିଲେ। ତୁମ {role} ଆକାଉଣ୍ଟ ଅପ୍ରୁଭ। ✅
ଏବେ ୱର୍କର ତୁମକୁ ଦେଖିପାରିବେ।
ଅଟକିଲେ {support}
{voice}
{closer}'),
('account_approved', 'or', 'email', 'business', '✅ {name}, ବିଜନେସ ଅପ୍ରୁଭ ହୋଇଗଲା!', '{greeting}

{hype}

ଆଡମିନ ଏବେ ତୁମ {role} ଆକାଉଣ୍ଟ ଅପ୍ରୁଭ କଲେ। ଏହା ସତ ହଁ। ✅

ତୁମେ KaaamNowରେ ଭେରିଫାଏଡ। ୱର୍କର ତୁମକୁ ଦେଖିପାରିବେ, ଆଉ କାମ ଆଗେଇ ପାରିବ।

ଭୁଲ ଲାଗିଲେ {support}କୁ ଲେଖ।

{voice}

{closer}

ଭଲପାଇ,
ଟିମ KaaamNow ❤️'),
('account_approved', 'ur', 'whatsapp', 'worker', '✅ اکاؤنٹ اپروو!', '{greeting}
{hype}
ایڈمن نے ہاں کہہ دی۔ تمہارا {role} اکاؤنٹ اپروو ہے۔ ✅
اب کام تمہیں ڈھونڈ سکتا ہے۔
اٹکو تو {support}
{voice}
{closer}'),
('account_approved', 'ur', 'email', 'worker', '✅ {name}، اکاؤنٹ اپروو ہو گیا!', '{greeting}

{hype}

ایڈمن نے ابھی تمہارا {role} اکاؤنٹ اپروو کیا۔ یہ سچی ہاں ہے۔ ✅

تم KaaamNow پر ویریفائیڈ ہو۔ کام تمہیں ڈھونڈ سکتا ہے، اور تم بھی کام ڈھونڈ سکتے ہو۔

غلط لگے تو {support} کو لکھو۔

{voice}

{closer}

پیار کے ساتھ,
ٹیم KaaamNow ❤️'),
('account_approved', 'ur', 'whatsapp', 'business', '✅ اکاؤنٹ اپروو!', '{greeting}
{hype}
ایڈمن نے ہاں کہہ دی۔ تمہارا {role} اکاؤنٹ اپروو ہے۔ ✅
اب ورکر تمہیں دیکھ سکتے ہیں۔
اٹکو تو {support}
{voice}
{closer}'),
('account_approved', 'ur', 'email', 'business', '✅ {name}، بزنس اپروو ہو گیا!', '{greeting}

{hype}

ایڈمن نے ابھی تمہارا {role} اکاؤنٹ اپروو کیا۔ یہ سچی ہاں ہے۔ ✅

تم KaaamNow پر ویریفائیڈ ہو۔ ورکر تمہیں دیکھ سکتے ہیں، اور کام آگے بڑھ سکتا ہے۔

غلط لگے تو {support} کو لکھو۔

{voice}

{closer}

پیار کے ساتھ,
ٹیم KaaamNow ❤️')
) AS seed(event, language_code, channel, audience, subject, body)
WHERE NOT EXISTS (
    SELECT 1 FROM customer_messages existing
    WHERE existing.event = seed.event::varchar
      AND existing.language_code = seed.language_code::varchar
      AND existing.channel = seed.channel::varchar
      AND existing.audience = seed.audience::varchar
);

INSERT INTO customer_messages (event, language_code, channel, audience, subject, body)
SELECT seed.event::varchar, seed.language_code::varchar, seed.channel::varchar,
       seed.audience::varchar, seed.subject::varchar, seed.body
FROM (VALUES
('account_rejected', 'en', 'whatsapp', 'worker', '👀 One fix, then you''re in', '{greeting}
{hype}
Admin couldn''t approve the {role} account yet.
Reason: {reason}
Fix that, then it can be checked again.
Stuck? {support}
{voice}
{closer}'),
('account_rejected', 'en', 'email', 'worker', '👀 {name}, one fix and you''re back in', '{greeting}

{hype}

An admin looked at your {role} account and couldn''t approve it yet.

Reason: {reason}

Fix that and send it back. If the note is confusing, write to {support}.

{voice}

{closer}

Lots of loveeeeee,
Team KaaamNow ❤️'),
('account_rejected', 'en', 'whatsapp', 'business', '👀 One fix on the business', '{greeting}
{hype}
Admin couldn''t approve the {role} account yet.
Reason: {reason}
Fix that, then workers can see you.
Stuck? {support}
{voice}
{closer}'),
('account_rejected', 'en', 'email', 'business', '👀 {name}, the business needs one fix', '{greeting}

{hype}

An admin looked at your {role} account and couldn''t approve it yet.

Reason: {reason}

Fix that and send it back. Workers stay hidden until this is sorted. If the note is confusing, write to {support}.

{voice}

{closer}

Lots of loveeeeee,
Team KaaamNow ❤️'),
('account_rejected', 'hi', 'whatsapp', 'worker', '👀 एक ठीक, फिर तुम अंदर', '{greeting}
{hype}
एडमिन अभी {role} अकाउंट अप्रूव नहीं कर पाया।
वजह: {reason}
इसे ठीक करो, फिर दोबारा देखा जाएगा।
अटको तो {support}
{voice}
{closer}'),
('account_rejected', 'hi', 'email', 'worker', '👀 {name}, एक ठीक और तुम वापस अंदर', '{greeting}

{hype}

एडमिन ने तुम्हारा {role} अकाउंट देखा और अभी अप्रूव नहीं कर पाया।

वजह: {reason}

इसे ठीक करके वापस भेजो। नोट समझ न आए तो {support} को लिखो।

{voice}

{closer}

प्यार सहित,
टीम KaaamNow ❤️'),
('account_rejected', 'hi', 'whatsapp', 'business', '👀 बिज़नेस पर एक ठीक', '{greeting}
{hype}
एडमिन अभी {role} अकाउंट अप्रूव नहीं कर पाया।
वजह: {reason}
इसे ठीक करो, फिर वर्कर तुम्हें देख पाएँगे।
अटको तो {support}
{voice}
{closer}'),
('account_rejected', 'hi', 'email', 'business', '👀 {name}, बिज़नेस में एक ठीक चाहिए', '{greeting}

{hype}

एडमिन ने तुम्हारा {role} अकाउंट देखा और अभी अप्रूव नहीं कर पाया।

वजह: {reason}

इसे ठीक करके वापस भेजो। यह सुलझने तक वर्कर तुम्हें नहीं देख पाएँगे। नोट समझ न आए तो {support} को लिखो।

{voice}

{closer}

प्यार सहित,
टीम KaaamNow ❤️'),
('account_rejected', 'ta', 'whatsapp', 'worker', '👀 ஒண்ணு சரி, அப்புறம் உள்ளே', '{greeting}
{hype}
அட்மின் இன்னும் {role} அக்கவுண்ட்டை அப்ரூவ் பண்ணல.
காரணம்: {reason}
இதை சரி பண்ணுங்க, மறுபடியும் பார்ப்போம்.
சிக்கினா {support}
{voice}
{closer}'),
('account_rejected', 'ta', 'email', 'worker', '👀 {name}, ஒண்ணு சரி பண்ணா உள்ளே', '{greeting}

{hype}

அட்மின் உங்க {role} அக்கவுண்ட்டை பார்த்து இன்னும் அப்ரூவ் பண்ணல.

காரணம்: {reason}

இதை சரி பண்ணி திருப்பி அனுப்புங்க. நோட்டு புரியலனா {support}க்கு எழுதுங்க.

{voice}

{closer}

அன்புடன்,
KaaamNow குழு ❤️'),
('account_rejected', 'ta', 'whatsapp', 'business', '👀 பிஸினஸ்ல ஒண்ணு சரி', '{greeting}
{hype}
அட்மின் இன்னும் {role} அக்கவுண்ட்டை அப்ரூவ் பண்ணல.
காரணம்: {reason}
இதை சரி பண்ணினா வொர்க்கர் உங்களை பார்ப்பாங்க.
சிக்கினா {support}
{voice}
{closer}'),
('account_rejected', 'ta', 'email', 'business', '👀 {name}, பிஸினஸ்ல ஒண்ணு சரி பண்ணணும்', '{greeting}

{hype}

அட்மின் உங்க {role} அக்கவுண்ட்டை பார்த்து இன்னும் அப்ரூவ் பண்ணல.

காரணம்: {reason}

இதை சரி பண்ணி திருப்பி அனுப்புங்க. இது சரியாகுற வரை வொர்க்கர் உங்களை பார்க்க மாட்டாங்க. நோட்டு புரியலனா {support}க்கு எழுதுங்க.

{voice}

{closer}

அன்புடன்,
KaaamNow குழு ❤️'),
('account_rejected', 'te', 'whatsapp', 'worker', '👀 ఒకటి సరిచేయి, అప్పుడు లోపల', '{greeting}
{hype}
అడ్మిన్ ఇంకా {role} అకౌంట్‌ను అప్రూవ్ చేయలేదు.
కారణం: {reason}
దీన్ని సరిచేయండి, మళ్లీ చూస్తాం.
ఇరుక్కుంటే {support}
{voice}
{closer}'),
('account_rejected', 'te', 'email', 'worker', '👀 {name}, ఒకటి సరిచేస్తే లోపల', '{greeting}

{hype}

అడ్మిన్ మీ {role} అకౌంట్ చూసి ఇంకా అప్రూవ్ చేయలేదు.

కారణం: {reason}

దీన్ని సరిచేసి తిరిగి పంపండి. నోట్ అర్థం కాకపోతే {support}కి రాయండి.

{voice}

{closer}

ప్రేమతో,
KaaamNow బృందం ❤️'),
('account_rejected', 'te', 'whatsapp', 'business', '👀 బిజినెస్‌లో ఒకటి సరిచేయి', '{greeting}
{hype}
అడ్మిన్ ఇంకా {role} అకౌంట్‌ను అప్రూవ్ చేయలేదు.
కారణం: {reason}
దీన్ని సరిచేస్తే వర్కర్లు మిమ్మల్ని చూస్తారు.
ఇరుక్కుంటే {support}
{voice}
{closer}'),
('account_rejected', 'te', 'email', 'business', '👀 {name}, బిజినెస్‌లో ఒకటి సరిచేయాలి', '{greeting}

{hype}

అడ్మిన్ మీ {role} అకౌంట్ చూసి ఇంకా అప్రూవ్ చేయలేదు.

కారణం: {reason}

దీన్ని సరిచేసి తిరిగి పంపండి. ఇది సరియయ్యే వరకు వర్కర్లు మిమ్మల్ని చూడరు. నోట్ అర్థం కాకపోతే {support}కి రాయండి.

{voice}

{closer}

ప్రేమతో,
KaaamNow బృందం ❤️'),
('account_rejected', 'kn', 'whatsapp', 'worker', '👀 ಒಂದು ಸರಿ, ಆಮೇಲೆ ಒಳಗೆ', '{greeting}
{hype}
ಅಡ್ಮಿನ್ ಇನ್ನೂ {role} ಖಾತೆಯನ್ನು ಅಪ್ರೂವ್ ಮಾಡಿಲ್ಲ.
ಕಾರಣ: {reason}
ಇದನ್ನು ಸರಿಪಡಿಸಿ, ಮತ್ತೆ ನೋಡ್ತೇವೆ.
ಸಿಕ್ಕಿದರೆ {support}
{voice}
{closer}'),
('account_rejected', 'kn', 'email', 'worker', '👀 {name}, ಒಂದು ಸರಿಪಡಿಸಿದರೆ ಒಳಗೆ', '{greeting}

{hype}

ಅಡ್ಮಿನ್ ನಿಮ್ಮ {role} ಖಾತೆ ನೋಡಿ ಇನ್ನೂ ಅಪ್ರೂವ್ ಮಾಡಿಲ್ಲ.

ಕಾರಣ: {reason}

ಇದನ್ನು ಸರಿಪಡಿಸಿ ಹಿಂದೆ ಕಳಿಸಿ. ನೋಟು ಅರ್ಥ ಆಗದಿದ್ದರೆ {support}ಗೆ ಬರೆಯಿರಿ.

{voice}

{closer}

ಪ್ರೀತಿಯಿಂದ,
KaaamNow ತಂಡ ❤️'),
('account_rejected', 'kn', 'whatsapp', 'business', '👀 ಬಿಸಿನೆಸ್‌ನಲ್ಲಿ ಒಂದು ಸರಿ', '{greeting}
{hype}
ಅಡ್ಮಿನ್ ಇನ್ನೂ {role} ಖಾತೆಯನ್ನು ಅಪ್ರೂವ್ ಮಾಡಿಲ್ಲ.
ಕಾರಣ: {reason}
ಇದನ್ನು ಸರಿಪಡಿಸಿದರೆ ವರ್ಕರ್ ನಿಮ್ಮನ್ನು ನೋಡ್ತಾರೆ.
ಸಿಕ್ಕಿದರೆ {support}
{voice}
{closer}'),
('account_rejected', 'kn', 'email', 'business', '👀 {name}, ಬಿಸಿನೆಸ್‌ಗೆ ಒಂದು ಸರಿ ಬೇಕು', '{greeting}

{hype}

ಅಡ್ಮಿನ್ ನಿಮ್ಮ {role} ಖಾತೆ ನೋಡಿ ಇನ್ನೂ ಅಪ್ರೂವ್ ಮಾಡಿಲ್ಲ.

ಕಾರಣ: {reason}

ಇದನ್ನು ಸರಿಪಡಿಸಿ ಹಿಂದೆ ಕಳಿಸಿ. ಇದು ಸರಿಯಾಗೋವರೆಗೆ ವರ್ಕರ್ ನಿಮ್ಮನ್ನು ನೋಡೋಲ್ಲ. ನೋಟು ಅರ್ಥ ಆಗದಿದ್ದರೆ {support}ಗೆ ಬರೆಯಿರಿ.

{voice}

{closer}

ಪ್ರೀತಿಯಿಂದ,
KaaamNow ತಂಡ ❤️'),
('account_rejected', 'ml', 'whatsapp', 'worker', '👀 ഒന്ന് ശരി, പിന്നെ അകത്ത്', '{greeting}
{hype}
അഡ്മിൻ ഇനിയും {role} അക്കൗണ്ട് അപ്രൂവ് ചെയ്തിട്ടില്ല.
കാരണം: {reason}
ഇത് ശരിയാക്കൂ, ഞങ്ങൾ വീണ്ടും നോക്കാം.
കുഴഞ്ഞാൽ {support}
{voice}
{closer}'),
('account_rejected', 'ml', 'email', 'worker', '👀 {name}, ഒന്ന് ശരിയാക്കിയാൽ അകത്ത്', '{greeting}

{hype}

അഡ്മിൻ നിങ്ങളുടെ {role} അക്കൗണ്ട് നോക്കി ഇനിയും അപ്രൂവ് ചെയ്തിട്ടില്ല.

കാരണം: {reason}

ഇത് ശരിയാക്കി തിരിച്ചയക്കൂ. കുറിപ്പ് മനസ്സിലായില്ലെങ്കിൽ {support}ന് എഴുതുക.

{voice}

{closer}

സ്നേഹത്തോടെ,
KaaamNow ടീം ❤️'),
('account_rejected', 'ml', 'whatsapp', 'business', '👀 ബിസിനസിൽ ഒന്ന് ശരി', '{greeting}
{hype}
അഡ്മിൻ ഇനിയും {role} അക്കൗണ്ട് അപ്രൂവ് ചെയ്തിട്ടില്ല.
കാരണം: {reason}
ഇത് ശരിയാക്കിയാൽ വർക്കർമാർ നിങ്ങളെ കാണും.
കുഴഞ്ഞാൽ {support}
{voice}
{closer}'),
('account_rejected', 'ml', 'email', 'business', '👀 {name}, ബിസിനസിന് ഒന്ന് ശരി വേണം', '{greeting}

{hype}

അഡ്മിൻ നിങ്ങളുടെ {role} അക്കൗണ്ട് നോക്കി ഇനിയും അപ്രൂവ് ചെയ്തിട്ടില്ല.

കാരണം: {reason}

ഇത് ശരിയാക്കി തിരിച്ചയക്കൂ. ഇത് ശരിയാകും വരെ വർക്കർമാർ നിങ്ങളെ കാണില്ല. കുറിപ്പ് മനസ്സിലായില്ലെങ്കിൽ {support}ന് എഴുതുക.

{voice}

{closer}

സ്നേഹത്തോടെ,
KaaamNow ടീം ❤️'),
('account_rejected', 'mr', 'whatsapp', 'worker', '👀 एक ठीक, मग आत', '{greeting}
{hype}
अॅडमिन अजून {role} अकाउंट अप्रूव्ह करू शकला नाही.
कारण: {reason}
हे ठीक कर, मग पुन्हा बघू.
अडकलंस तर {support}
{voice}
{closer}'),
('account_rejected', 'mr', 'email', 'worker', '👀 {name}, एक ठीक केलं की आत', '{greeting}

{hype}

अॅडमिनने तुझा {role} अकाउंट बघितला आणि अजून अप्रूव्ह केला नाही.

कारण: {reason}

हे ठीक करून परत पाठव. नोट कळली नाही तर {support} ला लिही.

{voice}

{closer}

प्रेमाने,
टीम KaaamNow ❤️'),
('account_rejected', 'mr', 'whatsapp', 'business', '👀 बिझनेसवर एक ठीक', '{greeting}
{hype}
अॅडमिन अजून {role} अकाउंट अप्रूव्ह करू शकला नाही.
कारण: {reason}
हे ठीक केलंस की वर्कर तुला पाहतील.
अडकलंस तर {support}
{voice}
{closer}'),
('account_rejected', 'mr', 'email', 'business', '👀 {name}, बिझनेसला एक ठीक हवं', '{greeting}

{hype}

अॅडमिनने तुझा {role} अकाउंट बघितला आणि अजून अप्रूव्ह केला नाही.

कारण: {reason}

हे ठीक करून परत पाठव. हे सुटेपर्यंत वर्कर तुला पाहणार नाहीत. नोट कळली नाही तर {support} ला लिही.

{voice}

{closer}

प्रेमाने,
टीम KaaamNow ❤️'),
('account_rejected', 'bn', 'whatsapp', 'worker', '👀 একটা ঠিক, তারপর ভেতরে', '{greeting}
{hype}
অ্যাডমিন এখনো {role} অ্যাকাউন্ট অ্যাপ্রুভ করতে পারেননি।
কারণ: {reason}
এটা ঠিক করো, তারপর আবার দেখা হবে।
আটকালে {support}
{voice}
{closer}'),
('account_rejected', 'bn', 'email', 'worker', '👀 {name}, একটা ঠিক করলে ভেতরে', '{greeting}

{hype}

অ্যাডমিন তোমার {role} অ্যাকাউন্ট দেখেছেন এবং এখনো অ্যাপ্রুভ করতে পারেননি।

কারণ: {reason}

এটা ঠিক করে ফেরত পাঠাও। নোট বোঝা না গেলে {support}-কে লিখো।

{voice}

{closer}

ভালোবেসে,
টিম KaaamNow ❤️'),
('account_rejected', 'bn', 'whatsapp', 'business', '👀 বিজনেসে একটা ঠিক', '{greeting}
{hype}
অ্যাডমিন এখনো {role} অ্যাকাউন্ট অ্যাপ্রুভ করতে পারেননি।
কারণ: {reason}
এটা ঠিক করলে ওয়ার্কার তোমাকে দেখতে পারবে।
আটকালে {support}
{voice}
{closer}'),
('account_rejected', 'bn', 'email', 'business', '👀 {name}, বিজনেসে একটা ঠিক লাগবে', '{greeting}

{hype}

অ্যাডমিন তোমার {role} অ্যাকাউন্ট দেখেছেন এবং এখনো অ্যাপ্রুভ করতে পারেননি।

কারণ: {reason}

এটা ঠিক করে ফেরত পাঠাও। এটা মিটে না যাওয়া পর্যন্ত ওয়ার্কার তোমাকে দেখতে পারবে না। নোট বোঝা না গেলে {support}-কে লিখো।

{voice}

{closer}

ভালোবেসে,
টিম KaaamNow ❤️'),
('account_rejected', 'gu', 'whatsapp', 'worker', '👀 એક સુધારો, પછી અંદર', '{greeting}
{hype}
એડમિન હજી {role} એકાઉન્ટ અપ્રૂવ કરી શક્યા નથી.
કારણ: {reason}
આ સુધારો, પછી ફરી જોવાશે.
અટકો તો {support}
{voice}
{closer}'),
('account_rejected', 'gu', 'email', 'worker', '👀 {name}, એક સુધારો અને અંદર', '{greeting}

{hype}

એડમિને તમારું {role} એકાઉન્ટ જોયું અને હજી અપ્રૂવ કરી શક્યા નથી.

કારણ: {reason}

આ સુધારીને પાછું મોકલો. નોંધ ન સમજાય તો {support} ને લખો.

{voice}

{closer}

પ્રેમથી,
ટીમ KaaamNow ❤️'),
('account_rejected', 'gu', 'whatsapp', 'business', '👀 બિઝનેસ પર એક સુધારો', '{greeting}
{hype}
એડમિન હજી {role} એકાઉન્ટ અપ્રૂવ કરી શક્યા નથી.
કારણ: {reason}
આ સુધારો તો વર્કર તમને જોઈ શકશે.
અટકો તો {support}
{voice}
{closer}'),
('account_rejected', 'gu', 'email', 'business', '👀 {name}, બિઝનેસમાં એક સુધારો જોઈએ', '{greeting}

{hype}

એડમિને તમારું {role} એકાઉન્ટ જોયું અને હજી અપ્રૂવ કરી શક્યા નથી.

કારણ: {reason}

આ સુધારીને પાછું મોકલો. આ ગોઠાય ત્યાં સુધી વર્કર તમને જોઈ શકશે નહીં. નોંધ ન સમજાય તો {support} ને લખો.

{voice}

{closer}

પ્રેમથી,
ટીમ KaaamNow ❤️'),
('account_rejected', 'pa', 'whatsapp', 'worker', '👀 ਇੱਕ ਠੀਕ, ਫਿਰ ਅੰਦਰ', '{greeting}
{hype}
ਐਡਮਿਨ ਅਜੇ {role} ਅਕਾਊਂਟ ਅਪਰੂਵ ਨਹੀਂ ਕਰ ਸਕਿਆ।
ਕਾਰਨ: {reason}
ਇਹ ਠੀਕ ਕਰੋ, ਫਿਰ ਦੁਬਾਰਾ ਵੇਖਿਆ ਜਾਵੇਗਾ।
ਅਟਕੋ ਤਾਂ {support}
{voice}
{closer}'),
('account_rejected', 'pa', 'email', 'worker', '👀 {name}, ਇੱਕ ਠੀਕ ਅਤੇ ਅੰਦਰ', '{greeting}

{hype}

ਐਡਮਿਨ ਨੇ ਤੁਹਾਡਾ {role} ਅਕਾਊਂਟ ਵੇਖਿਆ ਅਤੇ ਅਜੇ ਅਪਰੂਵ ਨਹੀਂ ਕਰ ਸਕਿਆ।

ਕਾਰਨ: {reason}

ਇਹ ਠੀਕ ਕਰਕੇ ਵਾਪਸ ਭੇਜੋ। ਨੋਟ ਸਮਝ ਨਾ ਆਵੇ ਤਾਂ {support} ਨੂੰ ਲਿਖੋ।

{voice}

{closer}

ਪਿਆਰ ਸਹਿਤ,
ਟੀਮ KaaamNow ❤️'),
('account_rejected', 'pa', 'whatsapp', 'business', '👀 ਬਿਜ਼ਨਸ ਤੇ ਇੱਕ ਠੀਕ', '{greeting}
{hype}
ਐਡਮਿਨ ਅਜੇ {role} ਅਕਾਊਂਟ ਅਪਰੂਵ ਨਹੀਂ ਕਰ ਸਕਿਆ।
ਕਾਰਨ: {reason}
ਇਹ ਠੀਕ ਕਰੋ, ਫਿਰ ਵਰਕਰ ਤੁਹਾਨੂੰ ਵੇਖ ਸਕਣਗੇ।
ਅਟਕੋ ਤਾਂ {support}
{voice}
{closer}'),
('account_rejected', 'pa', 'email', 'business', '👀 {name}, ਬਿਜ਼ਨਸ ਵਿੱਚ ਇੱਕ ਠੀਕ ਚਾਹੀਦੀ', '{greeting}

{hype}

ਐਡਮਿਨ ਨੇ ਤੁਹਾਡਾ {role} ਅਕਾਊਂਟ ਵੇਖਿਆ ਅਤੇ ਅਜੇ ਅਪਰੂਵ ਨਹੀਂ ਕਰ ਸਕਿਆ।

ਕਾਰਨ: {reason}

ਇਹ ਠੀਕ ਕਰਕੇ ਵਾਪਸ ਭੇਜੋ। ਇਹ ਸੁਲझਣ ਤੱਕ ਵਰਕਰ ਤੁਹਾਨੂੰ ਨਹੀਂ ਵੇਖ ਸਕਣਗੇ। ਨੋਟ ਸਮਝ ਨਾ ਆਵੇ ਤਾਂ {support} ਨੂੰ ਲਿਖੋ।

{voice}

{closer}

ਪਿਆਰ ਸਹਿਤ,
ਟੀਮ KaaamNow ❤️'),
('account_rejected', 'or', 'whatsapp', 'worker', '👀 ଗୋଟିଏ ଠିକ, ପରେ ଭିତରେ', '{greeting}
{hype}
ଆଡମିନ ଏଯାଏଁ {role} ଆକାଉଣ୍ଟ ଅପ୍ରୁଭ କରିପାରିଲେ ନାହିଁ।
କାରଣ: {reason}
ଏହା ଠିକ କର, ପୁଣି ଦେଖାଯିବ।
ଅଟକିଲେ {support}
{voice}
{closer}'),
('account_rejected', 'or', 'email', 'worker', '👀 {name}, ଗୋଟିଏ ଠିକ କଲେ ଭିତରେ', '{greeting}

{hype}

ଆଡମିନ ତୁମ {role} ଆକାଉଣ୍ଟ ଦେଖି ଏଯାଏଁ ଅପ୍ରୁଭ କରିପାରିଲେ ନାହିଁ।

କାରଣ: {reason}

ଏହା ଠିକ କରି ଫେରସ୍ତ ପଠାଅ। ନୋଟ ବୁଝାନଗଲେ {support}କୁ ଲେଖ।

{voice}

{closer}

ଭଲପାଇ,
ଟିମ KaaamNow ❤️'),
('account_rejected', 'or', 'whatsapp', 'business', '👀 ବିଜନେସରେ ଗୋଟିଏ ଠିକ', '{greeting}
{hype}
ଆଡମିନ ଏଯାଏଁ {role} ଆକାଉଣ୍ଟ ଅପ୍ରୁଭ କରିପାରିଲେ ନାହିଁ।
କାରଣ: {reason}
ଏହା ଠିକ କଲେ ୱର୍କର ତୁମକୁ ଦେଖିପାରିବେ।
ଅଟକିଲେ {support}
{voice}
{closer}'),
('account_rejected', 'or', 'email', 'business', '👀 {name}, ବିଜନେସରେ ଗୋଟିଏ ଠିକ ଦରକାର', '{greeting}

{hype}

ଆଡମିନ ତୁମ {role} ଆକାଉଣ୍ଟ ଦେଖି ଏଯାଏଁ ଅପ୍ରୁଭ କରିପାରିଲେ ନାହିଁ।

କାରଣ: {reason}

ଏହା ଠିକ କରି ଫେରସ୍ତ ପଠାଅ। ଏହା ସୁଝିବା ପର୍ଯ୍ୟନ୍ତ ୱର୍କର ତୁମକୁ ଦେଖିପାରିବେ ନାହିଁ। ନୋଟ ବୁଝାନଗଲେ {support}କୁ ଲେଖ।

{voice}

{closer}

ଭଲପାଇ,
ଟିମ KaaamNow ❤️'),
('account_rejected', 'ur', 'whatsapp', 'worker', '👀 ایک ٹھیک، پھر اندر', '{greeting}
{hype}
ایڈمن ابھی {role} اکاؤنٹ اپروو نہیں کر سکا۔
وجہ: {reason}
اسے ٹھیک کرو، پھر دوبارہ دیکھا جائے گا۔
اٹکو تو {support}
{voice}
{closer}'),
('account_rejected', 'ur', 'email', 'worker', '👀 {name}، ایک ٹھیک اور اندر', '{greeting}

{hype}

ایڈمن نے تمہارا {role} اکاؤنٹ دیکھا اور ابھی اپروو نہیں کر سکا۔

وجہ: {reason}

اسے ٹھیک کرکے واپس بھیجو۔ نوٹ سمجھ نہ آئے تو {support} کو لکھو۔

{voice}

{closer}

پیار کے ساتھ,
ٹیم KaaamNow ❤️'),
('account_rejected', 'ur', 'whatsapp', 'business', '👀 بزنس پر ایک ٹھیک', '{greeting}
{hype}
ایڈمن ابھی {role} اکاؤنٹ اپروو نہیں کر سکا۔
وجہ: {reason}
اسے ٹھیک کرو، پھر ورکر تمہیں دیکھ سکیں گے۔
اٹکو تو {support}
{voice}
{closer}'),
('account_rejected', 'ur', 'email', 'business', '👀 {name}، بزنس میں ایک ٹھیک چاہیے', '{greeting}

{hype}

ایڈمن نے تمہارا {role} اکاؤنٹ دیکھا اور ابھی اپروو نہیں کر سکا۔

وجہ: {reason}

اسے ٹھیک کرکے واپس بھیجو۔ یہ حل ہونے تک ورکر تمہیں نہیں دیکھ سکیں گے۔ نوٹ سمجھ نہ آئے تو {support} کو لکھو۔

{voice}

{closer}

پیار کے ساتھ,
ٹیم KaaamNow ❤️')
) AS seed(event, language_code, channel, audience, subject, body)
WHERE NOT EXISTS (
    SELECT 1 FROM customer_messages existing
    WHERE existing.event = seed.event::varchar
      AND existing.language_code = seed.language_code::varchar
      AND existing.channel = seed.channel::varchar
      AND existing.audience = seed.audience::varchar
);
