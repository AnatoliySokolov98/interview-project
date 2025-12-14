-- Pokemon Interview Database Seed
-- Run with: psql -d your_database -f db.seed.sql

-- ============================================
-- SCHEMA
-- ============================================

DROP TABLE IF EXISTS pokemon_abilities CASCADE;
DROP TABLE IF EXISTS pokemon CASCADE;
DROP TABLE IF EXISTS abilities CASCADE;
DROP TABLE IF EXISTS locations CASCADE;
DROP TABLE IF EXISTS types CASCADE;

CREATE TABLE types (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE locations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    region VARCHAR(50) NOT NULL
);

CREATE TABLE abilities (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE pokemon (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    type1_id INTEGER NOT NULL REFERENCES types(id),
    type2_id INTEGER REFERENCES types(id),
    location_id INTEGER REFERENCES locations(id),
    hp INTEGER NOT NULL,
    attack INTEGER NOT NULL,
    defense INTEGER NOT NULL,
    speed INTEGER NOT NULL,
    generation INTEGER NOT NULL
);

CREATE TABLE pokemon_abilities (
    pokemon_id INTEGER NOT NULL REFERENCES pokemon(id),
    ability_id INTEGER NOT NULL REFERENCES abilities(id),
    is_hidden BOOLEAN NOT NULL DEFAULT FALSE,
    PRIMARY KEY (pokemon_id, ability_id)
);

-- ============================================
-- SEED DATA
-- ============================================

-- Types
INSERT INTO types (id, name) VALUES
(1, 'Normal'),
(2, 'Fire'),
(3, 'Water'),
(4, 'Electric'),
(5, 'Grass'),
(6, 'Ice'),
(7, 'Fighting'),
(8, 'Poison'),
(9, 'Ground'),
(10, 'Flying'),
(11, 'Psychic'),
(12, 'Bug'),
(13, 'Rock'),
(14, 'Ghost'),
(15, 'Dragon'),
(16, 'Dark'),
(17, 'Steel'),
(18, 'Fairy');

-- Locations
INSERT INTO locations (id, name, region) VALUES
(1, 'Pallet Town', 'Kanto'),
(2, 'Viridian Forest', 'Kanto'),
(3, 'Mt. Moon', 'Kanto'),
(4, 'Cerulean City', 'Kanto'),
(5, 'Vermilion City', 'Kanto'),
(6, 'Celadon City', 'Kanto'),
(7, 'Lavender Town', 'Kanto'),
(8, 'Safari Zone', 'Kanto'),
(9, 'Cinnabar Island', 'Kanto'),
(10, 'New Bark Town', 'Johto'),
(11, 'Violet City', 'Johto'),
(12, 'Azalea Town', 'Johto'),
(13, 'Goldenrod City', 'Johto'),
(14, 'Ecruteak City', 'Johto'),
(15, 'Lake of Rage', 'Johto'),
(16, 'Blackthorn City', 'Johto'),
(17, 'Littleroot Town', 'Hoenn'),
(18, 'Petalburg Woods', 'Hoenn'),
(19, 'Rustboro City', 'Hoenn'),
(20, 'Slateport City', 'Hoenn');

-- Abilities
INSERT INTO abilities (id, name, description) VALUES
(1, 'Overgrow', 'Powers up Grass-type moves when HP is low.'),
(2, 'Blaze', 'Powers up Fire-type moves when HP is low.'),
(3, 'Torrent', 'Powers up Water-type moves when HP is low.'),
(4, 'Static', 'May cause paralysis if touched.'),
(5, 'Intimidate', 'Lowers the opposing Pokemon''s Attack stat.'),
(6, 'Levitate', 'Gives immunity to Ground-type moves.'),
(7, 'Chlorophyll', 'Boosts Speed in sunshine.'),
(8, 'Solar Power', 'Boosts Sp. Atk in sunshine but loses HP.'),
(9, 'Rain Dish', 'Recovers HP in rain.'),
(10, 'Swift Swim', 'Boosts Speed in rain.'),
(11, 'Lightning Rod', 'Draws Electric moves to raise Sp. Atk.'),
(12, 'Flame Body', 'May burn if touched.'),
(13, 'Guts', 'Boosts Attack if there is a status problem.'),
(14, 'Thick Fat', 'Reduces Fire and Ice damage.'),
(15, 'Pressure', 'Raises opposing Pokemon''s PP usage.'),
(16, 'Inner Focus', 'Prevents flinching.'),
(17, 'Synchronize', 'Passes on status problems.'),
(18, 'Clear Body', 'Prevents stat reduction.'),
(19, 'Natural Cure', 'Heals status on switching out.'),
(20, 'Shed Skin', 'May heal status problems.'),
(21, 'Keen Eye', 'Prevents accuracy loss.'),
(22, 'Compound Eyes', 'Boosts move accuracy.'),
(23, 'Swarm', 'Powers up Bug-type moves when HP is low.'),
(24, 'Sturdy', 'Cannot be knocked out with one hit.'),
(25, 'Rock Head', 'Protects from recoil damage.');

-- Pokemon (Kanto - Gen 1)
INSERT INTO pokemon (id, name, type1_id, type2_id, location_id, hp, attack, defense, speed, generation) VALUES
(1, 'Bulbasaur', 5, 8, 1, 45, 49, 49, 45, 1),
(2, 'Ivysaur', 5, 8, NULL, 60, 62, 63, 60, 1),
(3, 'Venusaur', 5, 8, NULL, 80, 82, 83, 80, 1),
(4, 'Charmander', 2, NULL, 1, 39, 52, 43, 65, 1),
(5, 'Charmeleon', 2, NULL, NULL, 58, 64, 58, 80, 1),
(6, 'Charizard', 2, 10, NULL, 78, 84, 78, 100, 1),
(7, 'Squirtle', 3, NULL, 1, 44, 48, 65, 43, 1),
(8, 'Wartortle', 3, NULL, NULL, 59, 63, 80, 58, 1),
(9, 'Blastoise', 3, NULL, NULL, 79, 83, 100, 78, 1),
(10, 'Caterpie', 12, NULL, 2, 45, 30, 35, 45, 1),
(11, 'Metapod', 12, NULL, 2, 50, 20, 55, 30, 1),
(12, 'Butterfree', 12, 10, 2, 60, 45, 50, 70, 1),
(13, 'Weedle', 12, 8, 2, 40, 35, 30, 50, 1),
(14, 'Kakuna', 12, 8, 2, 45, 25, 50, 35, 1),
(15, 'Beedrill', 12, 8, 2, 65, 90, 40, 75, 1),
(16, 'Pidgey', 1, 10, 2, 40, 45, 40, 56, 1),
(17, 'Pidgeotto', 1, 10, NULL, 63, 60, 55, 71, 1),
(18, 'Pidgeot', 1, 10, NULL, 83, 80, 75, 101, 1),
(19, 'Rattata', 1, NULL, 1, 30, 56, 35, 72, 1),
(20, 'Raticate', 1, NULL, NULL, 55, 81, 60, 97, 1),
(21, 'Pikachu', 4, NULL, 2, 35, 55, 40, 90, 1),
(22, 'Raichu', 4, NULL, NULL, 60, 90, 55, 110, 1),
(23, 'Sandshrew', 9, NULL, 3, 50, 75, 85, 40, 1),
(24, 'Sandslash', 9, NULL, NULL, 75, 100, 110, 65, 1),
(25, 'Nidoran F', 8, NULL, 8, 55, 47, 52, 41, 1),
(26, 'Nidorina', 8, NULL, 8, 70, 62, 67, 56, 1),
(27, 'Nidoqueen', 8, 9, NULL, 90, 92, 87, 76, 1),
(28, 'Nidoran M', 8, NULL, 8, 46, 57, 40, 50, 1),
(29, 'Nidorino', 8, NULL, 8, 61, 72, 57, 65, 1),
(30, 'Nidoking', 8, 9, NULL, 81, 102, 77, 85, 1),
(31, 'Clefairy', 18, NULL, 3, 70, 45, 48, 35, 1),
(32, 'Clefable', 18, NULL, NULL, 95, 70, 73, 60, 1),
(33, 'Vulpix', 2, NULL, 3, 38, 41, 40, 65, 1),
(34, 'Ninetales', 2, NULL, NULL, 73, 76, 75, 100, 1),
(35, 'Jigglypuff', 1, 18, 3, 115, 45, 20, 20, 1),
(36, 'Wigglytuff', 1, 18, NULL, 140, 70, 45, 45, 1),
(37, 'Zubat', 8, 10, 3, 40, 45, 35, 55, 1),
(38, 'Golbat', 8, 10, NULL, 75, 80, 70, 90, 1),
(39, 'Oddish', 5, 8, 6, 45, 50, 55, 30, 1),
(40, 'Gloom', 5, 8, 6, 60, 65, 70, 40, 1),
(41, 'Vileplume', 5, 8, NULL, 75, 80, 85, 50, 1),
(42, 'Paras', 12, 5, 8, 35, 70, 55, 25, 1),
(43, 'Parasect', 12, 5, 8, 60, 95, 80, 30, 1),
(44, 'Venonat', 12, 8, 8, 60, 55, 50, 45, 1),
(45, 'Venomoth', 12, 8, NULL, 70, 65, 60, 90, 1),
(46, 'Diglett', 9, NULL, 4, 10, 55, 25, 95, 1),
(47, 'Dugtrio', 9, NULL, NULL, 35, 100, 50, 120, 1),
(48, 'Meowth', 1, NULL, 5, 40, 45, 35, 90, 1),
(49, 'Persian', 1, NULL, NULL, 65, 70, 60, 115, 1),
(50, 'Psyduck', 3, NULL, 4, 50, 52, 48, 55, 1),
(51, 'Golduck', 3, NULL, NULL, 80, 82, 78, 85, 1),
(52, 'Growlithe', 2, NULL, 9, 55, 70, 45, 60, 1),
(53, 'Arcanine', 2, NULL, NULL, 90, 110, 80, 95, 1),
(54, 'Poliwag', 3, NULL, 4, 40, 50, 40, 90, 1),
(55, 'Poliwhirl', 3, NULL, NULL, 65, 65, 65, 90, 1),
(56, 'Poliwrath', 3, 7, NULL, 90, 95, 95, 70, 1),
(57, 'Abra', 11, NULL, 6, 25, 20, 15, 90, 1),
(58, 'Kadabra', 11, NULL, NULL, 40, 35, 30, 105, 1),
(59, 'Alakazam', 11, NULL, NULL, 55, 50, 45, 120, 1),
(60, 'Machop', 7, NULL, 3, 70, 80, 50, 35, 1),
(61, 'Machoke', 7, NULL, NULL, 80, 100, 70, 45, 1),
(62, 'Machamp', 7, NULL, NULL, 90, 130, 80, 55, 1),
(63, 'Bellsprout', 5, 8, 6, 50, 75, 35, 40, 1),
(64, 'Weepinbell', 5, 8, NULL, 65, 90, 50, 55, 1),
(65, 'Victreebel', 5, 8, NULL, 80, 105, 65, 70, 1),
(66, 'Tentacool', 3, 8, 5, 40, 40, 35, 70, 1),
(67, 'Tentacruel', 3, 8, NULL, 80, 70, 65, 100, 1),
(68, 'Geodude', 13, 9, 3, 40, 80, 100, 20, 1),
(69, 'Graveler', 13, 9, NULL, 55, 95, 115, 35, 1),
(70, 'Golem', 13, 9, NULL, 80, 120, 130, 45, 1),
(71, 'Ponyta', 2, NULL, 9, 50, 85, 55, 90, 1),
(72, 'Rapidash', 2, NULL, NULL, 65, 100, 70, 105, 1),
(73, 'Slowpoke', 3, 11, 4, 90, 65, 65, 15, 1),
(74, 'Slowbro', 3, 11, NULL, 95, 75, 110, 30, 1),
(75, 'Magnemite', 4, 17, 5, 25, 35, 70, 45, 1),
(76, 'Magneton', 4, 17, NULL, 50, 60, 95, 70, 1),
(77, 'Gastly', 14, 8, 7, 30, 35, 30, 80, 1),
(78, 'Haunter', 14, 8, 7, 45, 50, 45, 95, 1),
(79, 'Gengar', 14, 8, NULL, 60, 65, 60, 110, 1),
(80, 'Onix', 13, 9, 3, 35, 45, 160, 70, 1),
(81, 'Drowzee', 11, NULL, 6, 60, 48, 45, 42, 1),
(82, 'Hypno', 11, NULL, NULL, 85, 73, 70, 67, 1),
(83, 'Krabby', 3, NULL, 5, 30, 105, 90, 50, 1),
(84, 'Kingler', 3, NULL, NULL, 55, 130, 115, 75, 1),
(85, 'Voltorb', 4, NULL, 5, 40, 30, 50, 100, 1),
(86, 'Electrode', 4, NULL, NULL, 60, 50, 70, 150, 1),
(87, 'Exeggcute', 5, 11, 8, 60, 40, 80, 40, 1),
(88, 'Exeggutor', 5, 11, NULL, 95, 95, 85, 55, 1),
(89, 'Cubone', 9, NULL, 7, 50, 50, 95, 35, 1),
(90, 'Marowak', 9, NULL, NULL, 60, 80, 110, 45, 1),
(91, 'Hitmonlee', 7, NULL, 6, 50, 120, 53, 87, 1),
(92, 'Hitmonchan', 7, NULL, 6, 50, 105, 79, 76, 1),
(93, 'Lickitung', 1, NULL, 8, 90, 55, 75, 30, 1),
(94, 'Koffing', 8, NULL, 9, 40, 65, 95, 35, 1),
(95, 'Weezing', 8, NULL, NULL, 65, 90, 120, 60, 1),
(96, 'Rhyhorn', 9, 13, 8, 80, 85, 95, 25, 1),
(97, 'Rhydon', 9, 13, NULL, 105, 130, 120, 40, 1),
(98, 'Chansey', 1, NULL, 8, 250, 5, 5, 50, 1),
(99, 'Tangela', 5, NULL, 8, 65, 55, 115, 60, 1),
(100, 'Kangaskhan', 1, NULL, 8, 105, 95, 80, 90, 1);

-- Pokemon (Johto - Gen 2)
INSERT INTO pokemon (id, name, type1_id, type2_id, location_id, hp, attack, defense, speed, generation) VALUES
(101, 'Chikorita', 5, NULL, 10, 45, 49, 65, 45, 2),
(102, 'Bayleef', 5, NULL, NULL, 60, 62, 80, 60, 2),
(103, 'Meganium', 5, NULL, NULL, 80, 82, 100, 80, 2),
(104, 'Cyndaquil', 2, NULL, 10, 39, 52, 43, 65, 2),
(105, 'Quilava', 2, NULL, NULL, 58, 64, 58, 80, 2),
(106, 'Typhlosion', 2, NULL, NULL, 78, 84, 78, 100, 2),
(107, 'Totodile', 3, NULL, 10, 50, 65, 64, 43, 2),
(108, 'Croconaw', 3, NULL, NULL, 65, 80, 80, 58, 2),
(109, 'Feraligatr', 3, NULL, NULL, 85, 105, 100, 78, 2),
(110, 'Sentret', 1, NULL, 10, 35, 46, 34, 20, 2),
(111, 'Furret', 1, NULL, NULL, 85, 76, 64, 90, 2),
(112, 'Hoothoot', 1, 10, 10, 60, 30, 30, 50, 2),
(113, 'Noctowl', 1, 10, NULL, 100, 50, 50, 70, 2),
(114, 'Ledyba', 12, 10, 11, 40, 20, 30, 55, 2),
(115, 'Ledian', 12, 10, NULL, 55, 35, 50, 85, 2),
(116, 'Spinarak', 12, 8, 12, 40, 60, 40, 30, 2),
(117, 'Ariados', 12, 8, NULL, 70, 90, 70, 40, 2),
(118, 'Crobat', 8, 10, NULL, 85, 90, 80, 130, 2),
(119, 'Chinchou', 3, 4, 20, 75, 38, 38, 67, 2),
(120, 'Lanturn', 3, 4, NULL, 125, 58, 58, 67, 2),
(121, 'Pichu', 4, NULL, 11, 20, 40, 15, 60, 2),
(122, 'Cleffa', 18, NULL, 3, 50, 25, 28, 15, 2),
(123, 'Igglybuff', 1, 18, 3, 90, 30, 15, 15, 2),
(124, 'Togepi', 18, NULL, 11, 35, 20, 65, 20, 2),
(125, 'Togetic', 18, 10, NULL, 55, 40, 85, 40, 2),
(126, 'Natu', 11, 10, 14, 40, 50, 45, 70, 2),
(127, 'Xatu', 11, 10, NULL, 65, 75, 70, 95, 2),
(128, 'Mareep', 4, NULL, 11, 55, 40, 40, 35, 2),
(129, 'Flaaffy', 4, NULL, NULL, 70, 55, 55, 45, 2),
(130, 'Ampharos', 4, NULL, NULL, 90, 75, 85, 55, 2),
(131, 'Bellossom', 5, NULL, NULL, 75, 80, 95, 50, 2),
(132, 'Marill', 3, 18, 3, 70, 20, 50, 40, 2),
(133, 'Azumarill', 3, 18, NULL, 100, 50, 80, 50, 2),
(134, 'Sudowoodo', 13, NULL, 12, 70, 100, 115, 30, 2),
(135, 'Politoed', 3, NULL, NULL, 90, 75, 75, 70, 2),
(136, 'Hoppip', 5, 10, 13, 35, 35, 40, 50, 2),
(137, 'Skiploom', 5, 10, NULL, 55, 45, 50, 80, 2),
(138, 'Jumpluff', 5, 10, NULL, 75, 55, 70, 110, 2),
(139, 'Aipom', 1, NULL, 12, 55, 70, 55, 85, 2),
(140, 'Sunkern', 5, NULL, 13, 30, 30, 30, 30, 2),
(141, 'Sunflora', 5, NULL, NULL, 75, 75, 55, 30, 2),
(142, 'Yanma', 12, 10, 12, 65, 65, 45, 95, 2),
(143, 'Wooper', 3, 9, 12, 55, 45, 45, 15, 2),
(144, 'Quagsire', 3, 9, NULL, 95, 85, 85, 35, 2),
(145, 'Espeon', 11, NULL, NULL, 65, 65, 60, 110, 2),
(146, 'Umbreon', 16, NULL, NULL, 95, 65, 110, 65, 2),
(147, 'Murkrow', 16, 10, 14, 60, 85, 42, 91, 2),
(148, 'Slowking', 3, 11, NULL, 95, 75, 80, 30, 2),
(149, 'Misdreavus', 14, NULL, 14, 60, 60, 60, 85, 2),
(150, 'Girafarig', 1, 11, 12, 70, 80, 65, 85, 2);

-- Pokemon (Hoenn - Gen 3)
INSERT INTO pokemon (id, name, type1_id, type2_id, location_id, hp, attack, defense, speed, generation) VALUES
(151, 'Treecko', 5, NULL, 17, 40, 45, 35, 70, 3),
(152, 'Grovyle', 5, NULL, NULL, 50, 65, 45, 95, 3),
(153, 'Sceptile', 5, NULL, NULL, 70, 85, 65, 120, 3),
(154, 'Torchic', 2, NULL, 17, 45, 60, 40, 45, 3),
(155, 'Combusken', 2, 7, NULL, 60, 85, 60, 55, 3),
(156, 'Blaziken', 2, 7, NULL, 80, 120, 70, 80, 3),
(157, 'Mudkip', 3, NULL, 17, 50, 70, 50, 40, 3),
(158, 'Marshtomp', 3, 9, NULL, 70, 85, 70, 50, 3),
(159, 'Swampert', 3, 9, NULL, 100, 110, 90, 60, 3),
(160, 'Poochyena', 16, NULL, 17, 35, 55, 35, 35, 3),
(161, 'Mightyena', 16, NULL, NULL, 70, 90, 70, 70, 3),
(162, 'Zigzagoon', 1, NULL, 17, 38, 30, 41, 60, 3),
(163, 'Linoone', 1, NULL, NULL, 78, 70, 61, 100, 3),
(164, 'Wurmple', 12, NULL, 18, 45, 45, 35, 20, 3),
(165, 'Silcoon', 12, NULL, 18, 50, 35, 55, 15, 3),
(166, 'Beautifly', 12, 10, NULL, 60, 70, 50, 65, 3),
(167, 'Cascoon', 12, NULL, 18, 50, 35, 55, 15, 3),
(168, 'Dustox', 12, 8, NULL, 60, 50, 70, 65, 3),
(169, 'Lotad', 3, 5, 18, 40, 30, 30, 30, 3),
(170, 'Lombre', 3, 5, NULL, 60, 50, 50, 50, 3),
(171, 'Ludicolo', 3, 5, NULL, 80, 70, 70, 70, 3),
(172, 'Seedot', 5, NULL, 18, 40, 40, 50, 30, 3),
(173, 'Nuzleaf', 5, 16, NULL, 70, 70, 40, 60, 3),
(174, 'Shiftry', 5, 16, NULL, 90, 100, 60, 80, 3),
(175, 'Taillow', 1, 10, 18, 40, 55, 30, 85, 3),
(176, 'Swellow', 1, 10, NULL, 60, 85, 60, 125, 3),
(177, 'Wingull', 3, 10, 20, 40, 30, 30, 85, 3),
(178, 'Pelipper', 3, 10, NULL, 60, 50, 100, 65, 3),
(179, 'Ralts', 11, 18, 19, 28, 25, 25, 40, 3),
(180, 'Kirlia', 11, 18, NULL, 38, 35, 35, 50, 3),
(181, 'Gardevoir', 11, 18, NULL, 68, 65, 65, 80, 3),
(182, 'Surskit', 12, 3, 18, 40, 30, 32, 65, 3),
(183, 'Masquerain', 12, 10, NULL, 70, 60, 62, 80, 3),
(184, 'Shroomish', 5, NULL, 18, 60, 40, 60, 35, 3),
(185, 'Breloom', 5, 7, NULL, 60, 130, 80, 70, 3),
(186, 'Slakoth', 1, NULL, 18, 60, 60, 60, 30, 3),
(187, 'Vigoroth', 1, NULL, NULL, 80, 80, 80, 90, 3),
(188, 'Slaking', 1, NULL, NULL, 150, 160, 100, 100, 3),
(189, 'Nincada', 12, 9, 19, 31, 45, 90, 40, 3),
(190, 'Ninjask', 12, 10, NULL, 61, 90, 45, 160, 3),
(191, 'Shedinja', 12, 14, NULL, 1, 90, 45, 40, 3),
(192, 'Whismur', 1, NULL, 19, 64, 51, 23, 28, 3),
(193, 'Loudred', 1, NULL, NULL, 84, 71, 43, 48, 3),
(194, 'Exploud', 1, NULL, NULL, 104, 91, 63, 68, 3),
(195, 'Makuhita', 7, NULL, 19, 72, 60, 30, 25, 3),
(196, 'Hariyama', 7, NULL, NULL, 144, 120, 60, 50, 3),
(197, 'Azurill', 1, 18, 18, 50, 20, 40, 20, 3),
(198, 'Nosepass', 13, NULL, 19, 30, 45, 135, 30, 3),
(199, 'Skitty', 1, NULL, 19, 50, 45, 45, 50, 3),
(200, 'Delcatty', 1, NULL, NULL, 70, 65, 65, 90, 3);

-- Pokemon Abilities (many-to-many relationships)
INSERT INTO pokemon_abilities (pokemon_id, ability_id, is_hidden) VALUES
-- Bulbasaur line
(1, 1, false), (1, 7, true),
(2, 1, false), (2, 7, true),
(3, 1, false), (3, 7, true),
-- Charmander line
(4, 2, false), (4, 8, true),
(5, 2, false), (5, 8, true),
(6, 2, false), (6, 8, true),
-- Squirtle line
(7, 3, false), (7, 9, true),
(8, 3, false), (8, 9, true),
(9, 3, false), (9, 9, true),
-- Caterpie line
(10, 20, false), (10, 22, true),
(11, 20, false),
(12, 22, false),
-- Weedle line
(13, 20, false),
(14, 20, false),
(15, 23, false),
-- Pidgey line
(16, 21, false), (16, 5, true),
(17, 21, false), (17, 5, true),
(18, 21, false), (18, 5, true),
-- Pikachu line
(21, 4, false), (21, 11, true),
(22, 4, false), (22, 11, true),
-- Sandshrew line
(23, 20, true),
(24, 20, true),
-- Vulpix line
(33, 12, false),
(34, 12, false),
-- Zubat line
(37, 16, false),
(38, 16, false),
-- Oddish line
(39, 7, false),
(40, 7, false),
(41, 7, false),
-- Growlithe line
(52, 5, false), (52, 12, false),
(53, 5, false), (53, 12, false),
-- Abra line
(57, 17, false), (57, 16, true),
(58, 17, false), (58, 16, true),
(59, 17, false), (59, 16, true),
-- Machop line
(60, 13, false),
(61, 13, false),
(62, 13, false),
-- Geodude line
(68, 25, false), (68, 24, false),
(69, 25, false), (69, 24, false),
(70, 25, false), (70, 24, false),
-- Gastly line
(77, 6, false),
(78, 6, false),
(79, 6, false),
-- Onix
(80, 25, false), (80, 24, false),
-- Rhyhorn line
(96, 25, false), (96, 11, true),
(97, 25, false), (97, 11, true),
-- Chansey
(98, 19, false), (98, 14, true),
-- Kangaskhan
(100, 5, true),
-- Chikorita line
(101, 1, false),
(102, 1, false),
(103, 1, false),
-- Cyndaquil line
(104, 2, false),
(105, 2, false),
(106, 2, false),
-- Totodile line
(107, 3, false),
(108, 3, false),
(109, 3, false),
-- Crobat
(118, 16, false),
-- Espeon
(145, 17, false),
-- Umbreon
(146, 17, false),
-- Treecko line
(151, 1, false),
(152, 1, false),
(153, 1, false),
-- Torchic line
(154, 2, false),
(155, 2, false),
(156, 2, false),
-- Mudkip line
(157, 3, false),
(158, 3, false),
(159, 3, false),
-- Ralts line
(179, 17, false),
(180, 17, false),
(181, 17, false),
-- Slakoth line (no abilities shown - they have Truant which isn't in our list)
-- Makuhita line
(195, 13, false), (195, 14, true),
(196, 13, false), (196, 14, true);

-- Reset sequences to continue after our manual IDs
SELECT setval('types_id_seq', (SELECT MAX(id) FROM types));
SELECT setval('locations_id_seq', (SELECT MAX(id) FROM locations));
SELECT setval('abilities_id_seq', (SELECT MAX(id) FROM abilities));
SELECT setval('pokemon_id_seq', (SELECT MAX(id) FROM pokemon));
