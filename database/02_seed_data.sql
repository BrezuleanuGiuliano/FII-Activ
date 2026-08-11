-- Sport Recommender Shop - date demo coerente

INSERT INTO app_user (email, password_hash, full_name, role, status) VALUES
('admin@gmail.com', 'demo:admin', 'Admin Principal', 'ADMIN', 'ACTIVE'),
('admin@sportshop.test', 'demo:admin123', 'Admin Demo', 'ADMIN', 'ACTIVE'),
('user@sportshop.test', 'demo:user123', 'User Demo', 'USER', 'ACTIVE'),
('admin@sportshop.local', 'demo:demo1234', 'Administrator SportShop', 'ADMIN', 'ACTIVE'),
('ana.popescu@example.com', 'demo:demo1234', 'Ana Popescu', 'USER', 'ACTIVE'),
('mihai.ionescu@example.com', 'demo:demo1234', 'Mihai Ionescu', 'USER', 'ACTIVE'),
('ioana.dumitru@example.com', 'demo:demo1234', 'Ioana Dumitru', 'USER', 'ACTIVE'),
('andrei.stan@example.com', 'demo:demo1234', 'Andrei Stan', 'USER', 'ACTIVE'),
('elena.marin@example.com', 'demo:demo1234', 'Elena Marin', 'USER', 'ACTIVE'),
('vlad.georgescu@example.com', 'demo:demo1234', 'Vlad Georgescu', 'USER', 'ACTIVE'),
('maria.enache@example.com', 'demo:demo1234', 'Maria Enache', 'USER', 'ACTIVE'),
('daniel.radu@example.com', 'demo:demo1234', 'Daniel Radu', 'USER', 'ACTIVE'),
('cristina.tudor@example.com', 'demo:demo1234', 'Cristina Tudor', 'USER', 'ACTIVE'),
('alexandru.neagu@example.com', 'demo:demo1234', 'Alexandru Neagu', 'USER', 'ACTIVE'),
('irina.voicu@example.com', 'demo:demo1234', 'Irina Voicu', 'USER', 'ACTIVE'),
('radu.pavel@example.com', 'demo:demo1234', 'Radu Pavel', 'USER', 'ACTIVE'),
('diana.ilie@example.com', 'demo:demo1234', 'Diana Ilie', 'USER', 'ACTIVE'),
('sorin.matei@example.com', 'demo:demo1234', 'Sorin Matei', 'USER', 'ACTIVE');

INSERT INTO user_profile (user_id, birth_date, gender, height_cm, weight_kg, city, phone, occupation)
SELECT user_id, birth_date::date, gender, height_cm, weight_kg, city, phone, occupation
FROM app_user u
JOIN (VALUES
('admin@gmail.com', '1990-01-10', 'N/A', 178, 76.00, 'Bucuresti', '0700000097', 'Administrator'),
('admin@sportshop.test', '1990-01-10', 'N/A', 178, 76.00, 'Bucuresti', '0700000098', 'Administrator'),
('user@sportshop.test', '2000-05-15', 'N/A', 172, 70.00, 'Bucuresti', '0700000099', 'Student'),
('admin@sportshop.local', '1990-01-10', 'N/A', 178, 76.00, 'Bucuresti', '0700000000', 'Administrator'),
('ana.popescu@example.com', '2002-04-14', 'F', 166, 61.50, 'Bucuresti', '0711000001', 'Studenta'),
('mihai.ionescu@example.com', '1999-08-20', 'M', 181, 83.00, 'Cluj-Napoca', '0711000002', 'Programator'),
('ioana.dumitru@example.com', '2001-11-03', 'F', 170, 65.00, 'Iasi', '0711000003', 'Studenta'),
('andrei.stan@example.com', '1998-02-27', 'M', 176, 79.00, 'Brasov', '0711000004', 'Inginer'),
('elena.marin@example.com', '2003-06-12', 'F', 164, 58.00, 'Timisoara', '0711000005', 'Studenta'),
('vlad.georgescu@example.com', '1997-12-01', 'M', 185, 88.00, 'Constanta', '0711000006', 'Manager'),
('maria.enache@example.com', '2000-09-17', 'F', 168, 63.20, 'Sibiu', '0711000007', 'Designer'),
('daniel.radu@example.com', '1996-03-08', 'M', 179, 81.40, 'Oradea', '0711000008', 'Profesor'),
('cristina.tudor@example.com', '2002-07-25', 'F', 162, 57.60, 'Craiova', '0711000009', 'Studenta'),
('alexandru.neagu@example.com', '1995-10-30', 'M', 183, 86.10, 'Bucuresti', '0711000010', 'Consultant'),
('irina.voicu@example.com', '2001-01-19', 'F', 169, 60.80, 'Ploiesti', '0711000011', 'Studenta'),
('radu.pavel@example.com', '1998-05-06', 'M', 174, 75.30, 'Pitesti', '0711000012', 'Analist'),
('diana.ilie@example.com', '2003-12-11', 'F', 171, 64.00, 'Arad', '0711000013', 'Studenta'),
('sorin.matei@example.com', '1994-04-22', 'M', 180, 84.70, 'Galati', '0711000014', 'Antreprenor')
) p(email, birth_date, gender, height_cm, weight_kg, city, phone, occupation) ON p.email = u.email;

INSERT INTO question (dimension_code, question_text, required, display_order) VALUES
('SCHEDULE', 'Care descrie cel mai bine programul tau zilnic?', TRUE, 1),
('FREE_TIME', 'Cat timp liber poti aloca saptamanal pentru sport?', TRUE, 2),
('CURRENT_ACTIVITY', 'Care este nivelul tau actual de activitate fizica?', TRUE, 3),
('PRIMARY_GOAL', 'Care este obiectivul tau principal?', TRUE, 4),
('SECONDARY_GOAL', 'Care este obiectivul tau secundar?', TRUE, 5),
('MEDICAL_RESTRICTION', 'Ai restrictii medicale importante?', TRUE, 6),
('BUDGET', 'Ce buget estimezi pentru echipament initial?', TRUE, 7),
('ACTIVITY_TYPE', 'Preferi sport individual, de echipa sau mixt?', TRUE, 8),
('ENVIRONMENT', 'Preferi activitati indoor sau outdoor?', TRUE, 9),
('EFFORT', 'Ce nivel de efort accepti?', TRUE, 10),
('TECHNICAL_PROGRESS', 'Cat de mult iti doresti progres tehnic?', TRUE, 11),
('COMPETITION_INTEREST', 'Cat de interesat esti de competitie?', TRUE, 12),
('EXPERIENCE', 'Ce istoric sportiv ai?', TRUE, 13),
('TRAINING_FREQUENCY', 'Cat de des vrei sa te antrenezi?', TRUE, 14),
('SOCIAL_PREFERENCE', 'Cat de importanta este socializarea?', TRUE, 15);

INSERT INTO question_option (question_id, option_code, option_label, numeric_value, display_order)
SELECT q.question_id, v.option_code, v.option_label, v.numeric_value, v.display_order
FROM question q
JOIN (VALUES
('SCHEDULE','SEDENTARY_OFFICE','Program sedentar de birou',1,1),
('SCHEDULE','SHIFT_BUSY','Program incarcat sau in ture',2,2),
('SCHEDULE','FLEXIBLE','Program flexibil',4,3),
('FREE_TIME','LOW','Sub 2 ore pe saptamana',90,1),
('FREE_TIME','MEDIUM','2-4 ore pe saptamana',210,2),
('FREE_TIME','HIGH','Peste 4 ore pe saptamana',360,3),
('CURRENT_ACTIVITY','LOW','Foarte rar',1,1),
('CURRENT_ACTIVITY','MEDIUM','Ocazional',3,2),
('CURRENT_ACTIVITY','HIGH','Constant',5,3),
('PRIMARY_GOAL','WEIGHT_LOSS','Slabire',NULL,1),
('PRIMARY_GOAL','TONING','Tonifiere',NULL,2),
('PRIMARY_GOAL','ENDURANCE','Rezistenta',NULL,3),
('PRIMARY_GOAL','RELAXATION','Relaxare',NULL,4),
('PRIMARY_GOAL','COMPETITION','Competitie',NULL,5),
('PRIMARY_GOAL','SOCIALIZATION','Socializare',NULL,6),
('SECONDARY_GOAL','WEIGHT_LOSS','Slabire',NULL,1),
('SECONDARY_GOAL','TONING','Tonifiere',NULL,2),
('SECONDARY_GOAL','ENDURANCE','Rezistenta',NULL,3),
('SECONDARY_GOAL','RELAXATION','Relaxare',NULL,4),
('SECONDARY_GOAL','COMPETITION','Competitie',NULL,5),
('SECONDARY_GOAL','SOCIALIZATION','Socializare',NULL,6),
('MEDICAL_RESTRICTION','NONE','Nu am restrictii',0,1),
('MEDICAL_RESTRICTION','KNEE_PAIN','Probleme genunchi',1,2),
('MEDICAL_RESTRICTION','BACK_PAIN','Probleme spate',1,3),
('MEDICAL_RESTRICTION','ASTHMA','Astmul limiteaza efortul intens',1,4),
('MEDICAL_RESTRICTION','SHOULDER_PAIN','Probleme umar',1,5),
('BUDGET','LOW','Buget redus: pana la 300 RON',250,1),
('BUDGET','MEDIUM','Buget mediu: 300-700 RON',550,2),
('BUDGET','HIGH','Buget ridicat: peste 700 RON',1000,3),
('ACTIVITY_TYPE','INDIVIDUAL','Individual',NULL,1),
('ACTIVITY_TYPE','TEAM','Echipa',NULL,2),
('ACTIVITY_TYPE','MIXED','Mixt',NULL,3),
('ENVIRONMENT','INDOOR','Indoor',NULL,1),
('ENVIRONMENT','OUTDOOR','Outdoor',NULL,2),
('ENVIRONMENT','BOTH','Ambele',NULL,3),
('EFFORT','LOW','Efort redus',2,1),
('EFFORT','MEDIUM','Efort mediu',3,2),
('EFFORT','HIGH','Efort ridicat',5,3),
('TECHNICAL_PROGRESS','LOW','Nu este important',1,1),
('TECHNICAL_PROGRESS','MEDIUM','Moderata',3,2),
('TECHNICAL_PROGRESS','HIGH','Foarte importanta',5,3),
('COMPETITION_INTEREST','LOW','Deloc sau foarte putin',1,1),
('COMPETITION_INTEREST','MEDIUM','Ocazional',3,2),
('COMPETITION_INTEREST','HIGH','Ridicat',5,3),
('EXPERIENCE','NONE','Incepator fara istoric',1,1),
('EXPERIENCE','SOME','Am practicat ocazional',3,2),
('EXPERIENCE','STRONG','Am practicat constant',5,3),
('TRAINING_FREQUENCY','LOW','1 data pe saptamana',1,1),
('TRAINING_FREQUENCY','MEDIUM','2-3 ori pe saptamana',3,2),
('TRAINING_FREQUENCY','HIGH','4+ ori pe saptamana',5,3),
('SOCIAL_PREFERENCE','LOW','Prefer individual',1,1),
('SOCIAL_PREFERENCE','MEDIUM','Mixt',3,2),
('SOCIAL_PREFERENCE','HIGH','Vreau grup sau echipa',5,3)
) v(dimension_code, option_code, option_label, numeric_value, display_order)
ON v.dimension_code = q.dimension_code;

DROP TABLE IF EXISTS seed_questionnaire_choices;
CREATE TEMP TABLE seed_questionnaire_choices (
    email VARCHAR(160), budget_code VARCHAR(80), schedule_code VARCHAR(80), free_time_code VARCHAR(80),
    current_activity_code VARCHAR(80), primary_goal_code VARCHAR(80), secondary_goal_code VARCHAR(80),
    medical_code VARCHAR(80), activity_type_code VARCHAR(80), environment_code VARCHAR(80),
    effort_code VARCHAR(80), technical_code VARCHAR(80), competition_code VARCHAR(80),
    experience_code VARCHAR(80), frequency_code VARCHAR(80), social_code VARCHAR(80)
);

INSERT INTO seed_questionnaire_choices VALUES
('ana.popescu@example.com','LOW','SEDENTARY_OFFICE','LOW','LOW','WEIGHT_LOSS','RELAXATION','NONE','INDIVIDUAL','OUTDOOR','MEDIUM','LOW','LOW','NONE','LOW','LOW'),
('mihai.ionescu@example.com','HIGH','FLEXIBLE','HIGH','HIGH','COMPETITION','ENDURANCE','NONE','TEAM','OUTDOOR','HIGH','HIGH','HIGH','STRONG','HIGH','HIGH'),
('ioana.dumitru@example.com','MEDIUM','SHIFT_BUSY','MEDIUM','MEDIUM','TONING','RELAXATION','BACK_PAIN','INDIVIDUAL','INDOOR','LOW','MEDIUM','LOW','SOME','MEDIUM','MEDIUM'),
('andrei.stan@example.com','MEDIUM','FLEXIBLE','MEDIUM','MEDIUM','SOCIALIZATION','WEIGHT_LOSS','KNEE_PAIN','TEAM','BOTH','MEDIUM','MEDIUM','MEDIUM','SOME','MEDIUM','HIGH'),
('elena.marin@example.com','LOW','SEDENTARY_OFFICE','LOW','LOW','RELAXATION','TONING','BACK_PAIN','INDIVIDUAL','INDOOR','LOW','LOW','LOW','NONE','LOW','LOW'),
('vlad.georgescu@example.com','HIGH','FLEXIBLE','HIGH','HIGH','ENDURANCE','COMPETITION','NONE','INDIVIDUAL','OUTDOOR','HIGH','HIGH','MEDIUM','STRONG','HIGH','MEDIUM'),
('maria.enache@example.com','MEDIUM','FLEXIBLE','MEDIUM','MEDIUM','TONING','SOCIALIZATION','NONE','MIXED','INDOOR','MEDIUM','HIGH','MEDIUM','SOME','MEDIUM','HIGH'),
('daniel.radu@example.com','HIGH','FLEXIBLE','HIGH','HIGH','COMPETITION','SOCIALIZATION','SHOULDER_PAIN','TEAM','INDOOR','HIGH','HIGH','HIGH','STRONG','HIGH','HIGH'),
('cristina.tudor@example.com','LOW','SHIFT_BUSY','LOW','LOW','RELAXATION','WEIGHT_LOSS','ASTHMA','INDIVIDUAL','BOTH','LOW','LOW','LOW','NONE','LOW','MEDIUM'),
('alexandru.neagu@example.com','HIGH','FLEXIBLE','HIGH','HIGH','TONING','COMPETITION','NONE','INDIVIDUAL','INDOOR','HIGH','HIGH','HIGH','STRONG','HIGH','MEDIUM'),
('irina.voicu@example.com','MEDIUM','SEDENTARY_OFFICE','MEDIUM','MEDIUM','WEIGHT_LOSS','TONING','KNEE_PAIN','INDIVIDUAL','INDOOR','MEDIUM','MEDIUM','LOW','SOME','MEDIUM','MEDIUM'),
('radu.pavel@example.com','MEDIUM','SHIFT_BUSY','MEDIUM','MEDIUM','SOCIALIZATION','ENDURANCE','NONE','TEAM','OUTDOOR','MEDIUM','MEDIUM','MEDIUM','SOME','MEDIUM','HIGH'),
('diana.ilie@example.com','LOW','SEDENTARY_OFFICE','MEDIUM','LOW','RELAXATION','TONING','NONE','INDIVIDUAL','INDOOR','LOW','MEDIUM','LOW','NONE','MEDIUM','MEDIUM'),
('sorin.matei@example.com','HIGH','FLEXIBLE','HIGH','HIGH','ENDURANCE','WEIGHT_LOSS','ASTHMA','INDIVIDUAL','OUTDOOR','MEDIUM','MEDIUM','MEDIUM','STRONG','HIGH','MEDIUM'),
('admin@sportshop.local','HIGH','FLEXIBLE','HIGH','HIGH','COMPETITION','TONING','NONE','MIXED','BOTH','HIGH','HIGH','HIGH','STRONG','HIGH','HIGH');

INSERT INTO questionnaire (user_id, status, estimated_budget, submitted_at)
SELECT u.user_id, 'COMPLETED', b.numeric_value, NOW() - (ROW_NUMBER() OVER (ORDER BY u.user_id) || ' days')::interval
FROM seed_questionnaire_choices s
JOIN app_user u ON u.email = s.email
JOIN question q ON q.dimension_code = 'BUDGET'
JOIN question_option b ON b.question_id = q.question_id AND b.option_code = s.budget_code;

INSERT INTO questionnaire_answer (questionnaire_id, question_id, option_id)
SELECT qu.questionnaire_id, q.question_id, qo.option_id
FROM seed_questionnaire_choices s
JOIN app_user u ON u.email = s.email
JOIN questionnaire qu ON qu.user_id = u.user_id
CROSS JOIN LATERAL (VALUES
('SCHEDULE', s.schedule_code),
('FREE_TIME', s.free_time_code),
('CURRENT_ACTIVITY', s.current_activity_code),
('PRIMARY_GOAL', s.primary_goal_code),
('SECONDARY_GOAL', s.secondary_goal_code),
('MEDICAL_RESTRICTION', s.medical_code),
('BUDGET', s.budget_code),
('ACTIVITY_TYPE', s.activity_type_code),
('ENVIRONMENT', s.environment_code),
('EFFORT', s.effort_code),
('TECHNICAL_PROGRESS', s.technical_code),
('COMPETITION_INTEREST', s.competition_code),
('EXPERIENCE', s.experience_code),
('TRAINING_FREQUENCY', s.frequency_code),
('SOCIAL_PREFERENCE', s.social_code)
) a(dimension_code, option_code)
JOIN question q ON q.dimension_code = a.dimension_code
JOIN question_option qo ON qo.question_id = q.question_id AND qo.option_code = a.option_code;

INSERT INTO sport (name, description, activity_type, environment_type, effort_level, technical_level, competition_level, social_level, weekly_minutes_min, monthly_cost_estimate) VALUES
('Alergare','Sport accesibil pentru rezistenta, slabire si rutina flexibila.','INDIVIDUAL','OUTDOOR',4,2,3,2,120,180),
('Inot','Activitate completa, blanda cu articulatiile si buna pentru recuperare.','INDIVIDUAL','INDOOR',3,3,2,2,120,300),
('Cycling','Antrenament de anduranta potrivit pentru outdoor si progres treptat.','INDIVIDUAL','OUTDOOR',4,3,3,3,180,650),
('Fitness acasa','Solutie flexibila pentru tonifiere si slabire cu buget controlat.','INDIVIDUAL','INDOOR',3,2,1,1,90,250),
('Sala fitness','Antrenament structurat pentru forta, tonifiere si progres masurabil.','INDIVIDUAL','INDOOR',4,3,3,3,180,500),
('Tenis','Sport tehnic, competitiv, potrivit pentru progres pe termen lung.','INDIVIDUAL','OUTDOOR',4,5,4,3,180,700),
('Baschet','Sport de echipa intens, social si competitiv.','TEAM','INDOOR',5,4,5,5,180,350),
('Volei','Sport de echipa cu efort moderat, coordonare si socializare.','TEAM','INDOOR',3,4,4,5,150,300),
('Fotbal recreativ','Sport outdoor de echipa, social si orientat spre rezistenta.','TEAM','OUTDOOR',5,3,4,5,180,300),
('Yoga','Activitate indoor pentru mobilitate, relaxare si control respirator.','INDIVIDUAL','INDOOR',1,3,1,2,90,180),
('Pilates','Antrenament controlat pentru postura, tonifiere si stabilitate.','INDIVIDUAL','INDOOR',2,3,1,2,90,220),
('Hiking','Activitate outdoor pentru rezistenta, relaxare si explorare.','MIXED','OUTDOOR',3,2,1,3,240,450),
('Badminton','Sport indoor accesibil, tehnic si social.','MIXED','INDOOR',3,4,3,4,120,250),
('Box fitness','Antrenament intens pentru tonifiere, cardio si progres tehnic.','INDIVIDUAL','INDOOR',5,4,3,3,150,400),
('Training de grup','Antrenament ghidat, social, potrivit pentru motivatie si rutina.','MIXED','INDOOR',4,2,2,5,150,300);

INSERT INTO sport_goal (sport_id, goal_code)
SELECT s.sport_id, v.goal_code
FROM sport s
JOIN (VALUES
('Alergare','WEIGHT_LOSS'),('Alergare','ENDURANCE'),('Alergare','RELAXATION'),
('Inot','ENDURANCE'),('Inot','RELAXATION'),('Inot','TONING'),
('Cycling','ENDURANCE'),('Cycling','WEIGHT_LOSS'),('Cycling','COMPETITION'),
('Fitness acasa','WEIGHT_LOSS'),('Fitness acasa','TONING'),('Fitness acasa','RELAXATION'),
('Sala fitness','TONING'),('Sala fitness','WEIGHT_LOSS'),('Sala fitness','COMPETITION'),
('Tenis','COMPETITION'),('Tenis','TONING'),('Tenis','SOCIALIZATION'),
('Baschet','COMPETITION'),('Baschet','SOCIALIZATION'),('Baschet','ENDURANCE'),
('Volei','SOCIALIZATION'),('Volei','COMPETITION'),('Volei','TONING'),
('Fotbal recreativ','SOCIALIZATION'),('Fotbal recreativ','ENDURANCE'),('Fotbal recreativ','WEIGHT_LOSS'),
('Yoga','RELAXATION'),('Yoga','TONING'),
('Pilates','TONING'),('Pilates','RELAXATION'),
('Hiking','ENDURANCE'),('Hiking','RELAXATION'),('Hiking','SOCIALIZATION'),
('Badminton','SOCIALIZATION'),('Badminton','TONING'),('Badminton','COMPETITION'),
('Box fitness','WEIGHT_LOSS'),('Box fitness','TONING'),('Box fitness','COMPETITION'),
('Training de grup','WEIGHT_LOSS'),('Training de grup','SOCIALIZATION'),('Training de grup','TONING')
) v(sport_name, goal_code) ON v.sport_name = s.name;

INSERT INTO medical_restriction (restriction_code, restriction_name, description) VALUES
('KNEE_PAIN','Probleme genunchi','Evita impactul repetat si pivotarile agresive.'),
('BACK_PAIN','Probleme spate','Evita incarcarea mare si miscarile necontrolate.'),
('ASTHMA','Astm sau limitari respiratorii','Atentie la efort intens si intervale foarte solicitante.'),
('SHOULDER_PAIN','Probleme umar','Evita miscarile repetate deasupra capului si contactul intens.'),
('ANKLE_INSTABILITY','Instabilitate glezna','Evita terenul accidentat si schimbarile rapide de directie.'),
('WRIST_PAIN','Probleme incheietura','Evita prizele puternice si impactul repetat in palma.'),
('HIP_PAIN','Probleme sold','Evita amplitudinea mare si alergarea intensa.'),
('CARDIO_LIMITATION','Limitare cardiovasculara','Necesita efort progresiv si monitorizare atenta.'),
('HIGH_BLOOD_PRESSURE','Tensiune ridicata','Evita varfurile intense de efort si apneea la exercitii.'),
('NECK_PAIN','Probleme cervicale','Evita socurile, contactul si pozitiile fixe prelungite.'),
('BALANCE_ISSUES','Probleme echilibru','Evita sporturile cu risc crescut de cadere.'),
('LOW_MOBILITY','Mobilitate redusa','Necesita activitati cu miscari controlate si progres treptat.'),
('RECENT_INJURY','Accidentare recenta','Evita intensitatea ridicata si contactul.'),
('JOINT_PAIN','Dureri articulare generale','Evita impactul si volumele mari de repetari.'),
('NO_RESTRICTION','Fara restrictii','Nu aplica penalizari in algoritmul de recomandare.');

INSERT INTO sport_restriction_rule (sport_id, restriction_id, penalty_points, rule_note)
SELECT s.sport_id, r.restriction_id, v.penalty, v.note
FROM sport s
JOIN (VALUES
('Alergare','KNEE_PAIN',35,'Impact repetat pe genunchi.'),
('Fotbal recreativ','KNEE_PAIN',40,'Schimbari rapide de directie.'),
('Baschet','KNEE_PAIN',35,'Sariturile si opririle bruste pot deranja.'),
('Hiking','KNEE_PAIN',20,'Coborarile lungi pot fi solicitante.'),
('Sala fitness','BACK_PAIN',25,'Exercitiile cu greutati necesita control.'),
('Box fitness','BACK_PAIN',25,'Rotatiile rapide pot accentua durerea.'),
('Cycling','BACK_PAIN',15,'Pozitia pe bicicleta poate solicita spatele.'),
('Alergare','ASTHMA',20,'Cardio sustinut in exterior.'),
('Baschet','ASTHMA',25,'Intervale intense.'),
('Fotbal recreativ','ASTHMA',25,'Efort intens si schimbari de ritm.'),
('Box fitness','ASTHMA',30,'Efort cardio ridicat.'),
('Inot','SHOULDER_PAIN',25,'Miscari repetitive ale umarului.'),
('Volei','SHOULDER_PAIN',35,'Lovituri repetate deasupra capului.'),
('Tenis','SHOULDER_PAIN',30,'Serviciul solicita umarul.'),
('Badminton','SHOULDER_PAIN',25,'Lovituri rapide cu bratul ridicat.')
) v(sport_name, restriction_code, penalty, note)
ON v.sport_name = s.name
JOIN medical_restriction r ON r.restriction_code = v.restriction_code;

INSERT INTO product_category (category_code, name, description) VALUES
('SHOES','Incaltaminte','Pantofi sport specifici activitatii.'),
('APPAREL','Imbracaminte','Tricouri, colanti, sorturi si echipament textil.'),
('BALL','Mingi','Mingi pentru sporturi de echipa.'),
('RACKET','Rachete','Rachete pentru tenis si badminton.'),
('MAT','Saltele','Saltele pentru antrenamente indoor.'),
('DUMBBELL','Gantere','Greutati pentru antrenament acasa sau sala.'),
('RESISTANCE_BAND','Benzi elastice','Accesorii pentru tonifiere si mobilitate.'),
('SWIM_GEAR','Echipament inot','Ochelari, casca si accesorii pentru bazin.'),
('BIKE_ACCESSORY','Accesorii cycling','Casca, manusi si lumini bicicleta.'),
('BACKPACK','Rucsac','Rucsacuri si accesorii hiking.'),
('GLOVES','Manusi','Manusi pentru sala, cycling sau box.'),
('PROTECTION','Protectii','Protectii si suporturi articulare.'),
('BOTTLE','Hidratare','Sticle si recipiente pentru apa.'),
('TRACKER','Monitorizare','Bratari si ceasuri sport.'),
('FOAM_ROLLER','Recuperare','Accesorii pentru recuperare musculara.');

INSERT INTO product (category_id, name, brand, description, price, level_target)
SELECT c.category_id, v.name, v.brand, v.description, v.price, v.level_target
FROM product_category c
JOIN (VALUES
('SHOES','Pantofi alergare Start','RunWay','Pantofi comozi pentru alergatori incepatori.',199.90,'BEGINNER'),
('SHOES','Pantofi alergare Tempo','RunWay','Pantofi versatili pentru antrenamente regulate.',349.90,'INTERMEDIATE'),
('SHOES','Pantofi performanta Carbon','RunWay','Pantofi rapizi pentru competitii.',699.90,'ADVANCED'),
('SHOES','Pantofi sala Flex','FitCore','Incaltaminte stabila pentru sala.',249.90,'ANY'),
('SHOES','Ghete hiking Trail','MountainPro','Ghete cu aderenta pentru trasee.',429.90,'ANY'),
('APPAREL','Tricou tehnic Basic','ActiveWear','Material respirabil pentru antrenament.',79.90,'ANY'),
('APPAREL','Colanti compresie','ActiveWear','Sustinere pentru efort mediu.',149.90,'INTERMEDIATE'),
('APPAREL','Sort sport echipa','TeamLine','Sort pentru baschet, volei sau fotbal.',89.90,'ANY'),
('APPAREL','Hanorac outdoor','MountainPro','Strat usor pentru drumetii.',219.90,'ANY'),
('BALL','Minge baschet Indoor','TeamLine','Minge pentru sala.',149.90,'ANY'),
('BALL','Minge volei Soft Touch','TeamLine','Minge pentru antrenament recreativ.',129.90,'ANY'),
('BALL','Minge fotbal Recreativ','TeamLine','Minge rezistenta pentru teren sintetic.',119.90,'ANY'),
('RACKET','Racheta tenis Club','CourtPro','Racheta potrivita pentru incepatori.',299.90,'BEGINNER'),
('RACKET','Racheta tenis Control','CourtPro','Racheta pentru joc tehnic.',599.90,'INTERMEDIATE'),
('RACKET','Racheta badminton Light','CourtPro','Racheta usoara pentru joc recreativ.',169.90,'ANY'),
('MAT','Saltea yoga Eco','ZenMove','Saltea aderenta pentru yoga.',119.90,'ANY'),
('MAT','Saltea pilates Comfort','ZenMove','Saltea groasa pentru exercitii controlate.',139.90,'ANY'),
('MAT','Saltea fitness Fold','FitCore','Saltea pliabila pentru fitness acasa.',99.90,'BEGINNER'),
('DUMBBELL','Set gantere 2x3kg','FitCore','Set usor pentru tonifiere.',159.90,'BEGINNER'),
('DUMBBELL','Set gantere ajustabile','FitCore','Ganterele potrivite pentru progres.',499.90,'INTERMEDIATE'),
('DUMBBELL','Kettlebell 16kg','FitCore','Greutate pentru exercitii avansate.',229.90,'ADVANCED'),
('RESISTANCE_BAND','Set benzi elastice','FitCore','Benzi cu rezistente diferite.',79.90,'ANY'),
('RESISTANCE_BAND','Mini bands','FitCore','Benzi scurte pentru activare musculara.',49.90,'ANY'),
('SWIM_GEAR','Ochelari inot Clear','AquaPro','Ochelari comozi pentru bazin.',89.90,'ANY'),
('SWIM_GEAR','Casca inot Silicone','AquaPro','Casca silicon pentru antrenament.',39.90,'ANY'),
('SWIM_GEAR','Pull buoy','AquaPro','Accesoriu tehnic pentru inot.',69.90,'INTERMEDIATE'),
('BIKE_ACCESSORY','Casca cycling Safe','CyclePro','Casca ventilata pentru ture.',199.90,'ANY'),
('BIKE_ACCESSORY','Manusi cycling Grip','CyclePro','Manusi cu protectie in palma.',79.90,'ANY'),
('BIKE_ACCESSORY','Set lumini bicicleta','CyclePro','Lumini fata-spate reincarcabile.',99.90,'ANY'),
('BACKPACK','Rucsac hiking 20L','MountainPro','Rucsac pentru ture de o zi.',249.90,'ANY'),
('BACKPACK','Bete trekking','MountainPro','Bete reglabile pentru trasee.',189.90,'ANY'),
('GLOVES','Manusi sala Grip','FitCore','Manusi pentru aparate si greutati.',69.90,'ANY'),
('GLOVES','Manusi box fitness','FightFit','Manusi pentru sac si clase cardio.',199.90,'ANY'),
('PROTECTION','Genunchiere suport','ActiveCare','Suport elastic pentru genunchi.',89.90,'ANY'),
('PROTECTION','Fasa elastica sport','ActiveCare','Protectie usoara articulatii.',39.90,'ANY'),
('PROTECTION','Protectie glezna','ActiveCare','Stabilizare usoara pentru glezna.',59.90,'ANY'),
('BOTTLE','Sticla sport 750ml','HydroRun','Sticla usoara pentru antrenamente.',39.90,'ANY'),
('BOTTLE','Bidon cycling 600ml','CyclePro','Bidon compatibil cu suport bicicleta.',34.90,'ANY'),
('TRACKER','Bratara fitness Start','PulseTech','Monitorizare pasi si puls.',199.90,'BEGINNER'),
('TRACKER','Ceas sport GPS','PulseTech','GPS si moduri de antrenament.',799.90,'ADVANCED'),
('FOAM_ROLLER','Foam roller Basic','RecoverPro','Recuperare musculara dupa efort.',89.90,'ANY'),
('FOAM_ROLLER','Minge masaj','RecoverPro','Accesoriu pentru puncte tensionate.',39.90,'ANY'),
('APPAREL','Kimono training usor','FightFit','Echipament textil pentru clase combative.',179.90,'ANY'),
('APPAREL','Maiou baschet','TeamLine','Maiou respirabil pentru sporturi de sala.',109.90,'ANY'),
('RACKET','Set fluturasi badminton','CourtPro','Fluturasi pentru antrenament.',49.90,'ANY')
) v(category_code, name, brand, description, price, level_target) ON v.category_code = c.category_code;

INSERT INTO inventory (product_id, quantity, min_quantity)
SELECT product_id,
       CASE WHEN product_id % 11 = 0 THEN 2 ELSE 8 + (product_id % 9) END,
       CASE WHEN product_id % 11 = 0 THEN 4 ELSE 3 END
FROM product;

INSERT INTO sport_equipment_rule (sport_id, category_id, level_target, mandatory, priority, quantity, max_budget_percent)
SELECT s.sport_id, c.category_id, v.level_target, v.mandatory, v.priority, v.quantity, v.max_budget_percent
FROM sport s
JOIN (VALUES
('Alergare','SHOES','ANY',TRUE,1,1,65),('Alergare','APPAREL','ANY',FALSE,3,1,30),('Alergare','BOTTLE','ANY',FALSE,5,1,15),('Alergare','TRACKER','ANY',FALSE,7,1,50),
('Inot','SWIM_GEAR','ANY',TRUE,1,1,45),('Inot','APPAREL','ANY',FALSE,4,1,25),('Inot','BOTTLE','ANY',FALSE,6,1,10),
('Cycling','BIKE_ACCESSORY','ANY',TRUE,1,1,45),('Cycling','BOTTLE','ANY',TRUE,2,1,10),('Cycling','GLOVES','ANY',FALSE,4,1,20),('Cycling','TRACKER','ADVANCED',FALSE,7,1,60),
('Fitness acasa','MAT','ANY',TRUE,1,1,45),('Fitness acasa','RESISTANCE_BAND','ANY',TRUE,2,1,30),('Fitness acasa','DUMBBELL','BEGINNER',FALSE,4,1,55),('Fitness acasa','FOAM_ROLLER','ANY',FALSE,6,1,25),
('Sala fitness','SHOES','ANY',TRUE,1,1,40),('Sala fitness','GLOVES','ANY',FALSE,3,1,20),('Sala fitness','DUMBBELL','INTERMEDIATE',FALSE,5,1,50),('Sala fitness','BOTTLE','ANY',FALSE,6,1,10),
('Tenis','RACKET','ANY',TRUE,1,1,70),('Tenis','SHOES','ANY',TRUE,2,1,45),('Tenis','APPAREL','ANY',FALSE,4,1,25),('Tenis','BOTTLE','ANY',FALSE,6,1,10),
('Baschet','BALL','ANY',TRUE,1,1,40),('Baschet','SHOES','ANY',TRUE,2,1,55),('Baschet','APPAREL','ANY',FALSE,3,1,25),('Baschet','BOTTLE','ANY',FALSE,6,1,10),
('Volei','BALL','ANY',TRUE,1,1,40),('Volei','SHOES','ANY',TRUE,2,1,55),('Volei','APPAREL','ANY',FALSE,4,1,25),
('Fotbal recreativ','BALL','ANY',TRUE,1,1,35),('Fotbal recreativ','SHOES','ANY',TRUE,2,1,55),('Fotbal recreativ','APPAREL','ANY',FALSE,3,1,25),('Fotbal recreativ','PROTECTION','ANY',FALSE,5,1,20),
('Yoga','MAT','ANY',TRUE,1,1,55),('Yoga','APPAREL','ANY',FALSE,3,1,30),('Yoga','FOAM_ROLLER','ANY',FALSE,5,1,25),
('Pilates','MAT','ANY',TRUE,1,1,55),('Pilates','RESISTANCE_BAND','ANY',FALSE,3,1,25),('Pilates','FOAM_ROLLER','ANY',FALSE,5,1,25),
('Hiking','SHOES','ANY',TRUE,1,1,55),('Hiking','BACKPACK','ANY',TRUE,2,1,45),('Hiking','APPAREL','ANY',FALSE,4,1,35),('Hiking','BOTTLE','ANY',FALSE,5,1,10),
('Badminton','RACKET','ANY',TRUE,1,1,55),('Badminton','SHOES','ANY',FALSE,3,1,45),('Badminton','APPAREL','ANY',FALSE,4,1,25),
('Box fitness','GLOVES','ANY',TRUE,1,1,50),('Box fitness','APPAREL','ANY',FALSE,3,1,25),('Box fitness','BOTTLE','ANY',FALSE,5,1,10),('Box fitness','FOAM_ROLLER','ANY',FALSE,6,1,25),
('Training de grup','SHOES','ANY',TRUE,1,1,45),('Training de grup','APPAREL','ANY',FALSE,3,1,30),('Training de grup','BOTTLE','ANY',FALSE,5,1,10),('Training de grup','MAT','ANY',FALSE,6,1,30)
) v(sport_name, category_code, level_target, mandatory, priority, quantity, max_budget_percent)
ON v.sport_name = s.name
JOIN product_category c ON c.category_code = v.category_code;

-- Date istorice simple pentru rapoarte initiale; functiile vor genera pachete/comenzi reale in demo.
INSERT INTO equipment_package (user_id, questionnaire_id, sport_id, user_level, total_price, budget_fit_score)
SELECT u.user_id, q.questionnaire_id, s.sport_id, 'BEGINNER', 179.80, 86
FROM app_user u
JOIN questionnaire q ON q.user_id = u.user_id
JOIN sport s ON s.name = 'Fitness acasa'
WHERE u.email = 'ana.popescu@example.com';

INSERT INTO package_item (package_id, product_id, quantity, unit_price, mandatory)
SELECT ep.package_id, p.product_id, 1, p.price, TRUE
FROM equipment_package ep
JOIN app_user u ON u.user_id = ep.user_id
JOIN product p ON p.name IN ('Saltea fitness Fold', 'Set benzi elastice')
WHERE u.email = 'ana.popescu@example.com';

INSERT INTO customer_order (user_id, package_id, status, total_amount)
SELECT ep.user_id, ep.package_id, 'PAID', ep.total_price
FROM equipment_package ep
JOIN app_user u ON u.user_id = ep.user_id
WHERE u.email = 'ana.popescu@example.com';

INSERT INTO order_item (order_id, product_id, quantity, unit_price)
SELECT co.order_id, pi.product_id, pi.quantity, pi.unit_price
FROM customer_order co
JOIN package_item pi ON pi.package_id = co.package_id;

-- Date operationale extinse pentru ca fiecare tabela importanta sa aiba minimum 15 randuri in demo.
INSERT INTO equipment_package (user_id, questionnaire_id, sport_id, user_level, total_price, budget_fit_score)
SELECT user_id, questionnaire_id, sport_id, user_level, total_price, budget_fit_score
FROM (
    SELECT u.user_id,
           q.questionnaire_id,
           s.sport_id,
           COALESCE(q.calculated_level, 'BEGINNER') AS user_level,
           279.80 + (ROW_NUMBER() OVER (ORDER BY q.questionnaire_id) * 7.50) AS total_price,
           72 + (ROW_NUMBER() OVER (ORDER BY q.questionnaire_id) % 24) AS budget_fit_score,
           ROW_NUMBER() OVER (ORDER BY q.questionnaire_id) AS rn
    FROM app_user u
    JOIN questionnaire q ON q.user_id = u.user_id
    JOIN sport s ON s.name = CASE
        WHEN MOD(q.questionnaire_id, 5) = 0 THEN 'Alergare'
        WHEN MOD(q.questionnaire_id, 5) = 1 THEN 'Fitness acasa'
        WHEN MOD(q.questionnaire_id, 5) = 2 THEN 'Yoga'
        WHEN MOD(q.questionnaire_id, 5) = 3 THEN 'Tenis'
        ELSE 'Hiking'
    END
    WHERE u.role = 'USER'
      AND u.email <> 'ana.popescu@example.com'
) seeded_packages
WHERE rn <= 14;

INSERT INTO package_item (package_id, product_id, quantity, unit_price, mandatory)
SELECT ep.package_id, p.product_id, 1, p.price, TRUE
FROM equipment_package ep
JOIN LATERAL (
    SELECT product_id, price
    FROM product
    WHERE name IN ('Pantofi alergare Start', 'Bidon sport 750ml')
    ORDER BY product_id
    LIMIT 2
) p ON TRUE
WHERE NOT EXISTS (
    SELECT 1
    FROM package_item pi
    WHERE pi.package_id = ep.package_id
      AND pi.product_id = p.product_id
);

INSERT INTO customer_order (user_id, package_id, status, total_amount)
SELECT ep.user_id,
       ep.package_id,
       CASE WHEN MOD(ep.package_id, 3) = 0 THEN 'PAID' ELSE 'CREATED' END,
       ep.total_price
FROM equipment_package ep
WHERE NOT EXISTS (
    SELECT 1
    FROM customer_order co
    WHERE co.package_id = ep.package_id
);

INSERT INTO order_item (order_id, product_id, quantity, unit_price)
SELECT co.order_id, pi.product_id, pi.quantity, pi.unit_price
FROM customer_order co
JOIN package_item pi ON pi.package_id = co.package_id
WHERE NOT EXISTS (
    SELECT 1
    FROM order_item oi
    WHERE oi.order_id = co.order_id
      AND oi.product_id = pi.product_id
);

INSERT INTO stock_alert (product_id, quantity, min_quantity, alert_message, resolved)
SELECT p.product_id,
       1,
       3,
       'Demo alerta stoc pentru ' || p.name,
       TRUE
FROM (
    SELECT product_id, name, ROW_NUMBER() OVER (ORDER BY product_id) AS rn
    FROM product
) p
WHERE p.rn <= 15;

INSERT INTO product_price_audit (product_id, old_price, new_price, changed_at)
SELECT p.product_id,
       p.price,
       ROUND((p.price * 1.05), 2),
       NOW() - (p.rn || ' days')::INTERVAL
FROM (
    SELECT product_id, price, ROW_NUMBER() OVER (ORDER BY product_id) AS rn
    FROM product
) p
WHERE p.rn <= 15;
