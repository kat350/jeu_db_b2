CREATE TABLE IF NOT EXISTS "characters" (
	"id" INTEGER NOT NULL,
	"name" VARCHAR,
	"hp" INTEGER,
	"defense" INTEGER,
	"attack" INTEGER,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "monsters" (
	"id" INTEGER NOT NULL,
	"name" VARCHAR,
	"hp" INTEGER,
	"defense" INTEGER,
	"attack" INTEGER,
	"id_dropable" INTEGER,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "items" (
	"id" INTEGER NOT NULL,
	"name" VARCHAR,
	"item_type" VARCHAR,
	"rarity" VARCHAR,
	"consumable" BOOLEAN,
	"id_effect" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id") REFERENCES "dropable"("id_item")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "effect" (
	"id" INTEGER NOT NULL,
	"name" VARCHAR,
	"values" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id") REFERENCES "items"("id_effect")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "difficulty" (
	"id" INTEGER NOT NULL,
	"lap" INTEGER,
	"health_multiplier" INTEGER,
	"attack_multiplier" INTEGER,
	"defense_multiplier" INTEGER,
	"item_mutiplier" INTEGER,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "rarities" (
	"id" INTEGER NOT NULL,
	"name" VARCHAR,
	"drop_rate" NUMERIC,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "saves" (
	"id" INTEGER NOT NULL,
	"player_name" VARCHAR,
	"score" INTEGER,
	"vague_actuelle" INTEGER,
	"monster_team" INTEGER,
	"id_inventaire" INTEGER,
	"team" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("monster_team") REFERENCES "monster_actuel"("id_team_monster")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "persos_actuel" (
	"id" INTEGER NOT NULL,
	"id_equipement" INTEGER,
	"id_team" INTEGER,
	"name" VARCHAR,
	"hp" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id_equipement") REFERENCES "equipement_actuel"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY ("id_team") REFERENCES "saves"("team")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "equipement_actuel" (
	"id" INTEGER NOT NULL,
	"id_item" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id_item") REFERENCES "items"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "monster_actuel" (
	"id" INTEGER NOT NULL,
	"id_team_monster" INTEGER,
	"name" VARCHAR,
	"hp" INTEGER,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "inventaire" (
	"id" INTEGER NOT NULL,
	"id-item" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id-item") REFERENCES "items"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION,
	FOREIGN KEY ("id") REFERENCES "saves"("id_inventaire")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "scores" (
	"id" INTEGER NOT NULL,
	"player_name" VARCHAR,
	"score" INTEGER,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "dropable" (
	"id" INTEGER NOT NULL,
	"id_item" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id") REFERENCES "monsters"("id_dropable")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS "vagues" (
	"id" INTEGER NOT NULL,
	"start_number" INTEGER,
	"end_number" INTEGER,
	"id_monsters" INTEGER,
	PRIMARY KEY("id"),
	FOREIGN KEY ("id_monsters") REFERENCES "monsters"("id")
	ON UPDATE NO ACTION ON DELETE NO ACTION
);

INSERT INTO "characters" ("id", "name", "hp", "defense", "attack") VALUES
(1, 'Guerrier', 100, 10, 15),
(2, 'Mage', 80, 5, 20),
(3, 'Archer', 90, 7, 18),
(4, 'Voleur', 85, 8, 22),
(5, 'Paladin', 110, 12, 14),
(6, 'Sorcier', 70, 3, 25),
(7, 'Chevalier', 120, 15, 17),
(8, 'Moine', 95, 9, 19),
(9, 'Berserker', 105, 6, 23),
(10, 'Chasseur', 100, 11, 16),
(11, 'Druide', 90, 8, 18),
(12, 'Nécromancien', 75, 4, 24),
(13, 'Barde', 85, 6, 15),
(14, 'Samouraï', 100, 10, 21),
(15, 'Templier', 115, 14, 16);

INSERT INTO "rarities" ("id", "name", "drop_rate") VALUES
(1, 'commune', 0.7),
(2, 'rare', 0.25),
(3, 'épique', 0.04),
(4, 'légendaire', 0.01);

INSERT INTO "effect" ("id", "name", "values") VALUES
(1, 'hp', 50),
(2, 'attack', 5),
(3, 'defense', 3),
(4, 'attack', 10),
(5, 'defense', 5),
(6, 'defense', 10),
(7, 'attack', 12),
(8, 'attack', 20),
(9, 'defense', 20),
(10, 'attack', 150),
(11, 'defense', -50),
(12, 'defense', 20),
(13, 'defense', 5),
(14, 'attack', 5),
(15, 'attack', 200),
(16, 'defense', -500),
(17, 'hp', 150),
(18, 'attack', 10),
(19, 'attack', 15),
(20, 'defense', 4),
(21, 'attack', 15),
(22, 'defense', 15),
(23, 'attack', 120),
(24, 'hp', 50);

INSERT INTO "items" ("id", "name", "item_type", "rarity", "consumable", "id_effect") VALUES
(1, 'Potion de soin', 'consommable', 'commune', 1, 1),
(2, 'Épée en fer rouillée', 'arme', 'commune', 0, 2),
(3, 'Bouclier en bois', 'armure', 'commune', 0, 3),
(4, 'Anneau magique', 'accessoire', 'rare', 0, 4),
(5, 'Bouclier en acier', 'armure', 'rare', 0, 6),
(6, 'Arc long', 'arme', 'rare', 0, 7),
(7, 'Dague empoisonnée', 'arme', 'épique', 0, 8),
(8, 'Bouclier en mithril', 'armure', 'épique', 0, 9),
(9, 'Excalibur', 'arme', 'légendaire', 0, 10),
(10, 'Cape d''invisibilité', 'armure', 'épique', 0, 12),
(11, 'Bottes de vitesse', 'armure', 'rare', 0, 13),
(12, 'Lame Vorpaline', 'arme', 'légendaire', 0, 15),
(13, 'Grande potion de soin', 'consommable', 'rare', 1, 17),
(14, 'Élixir de force', 'consommable', 'rare', 1, 18),
(15, 'Hache de guerre', 'arme', 'rare', 0, 19),
(16, 'Casque en fer', 'armure', 'commune', 0, 20),
(17, 'Amulette du dragon', 'accessoire', 'épique', 0, 21),
(18, 'Bâton de l''archimage', 'arme', 'légendaire', 0, 23);

INSERT INTO "dropable" ("id", "id_item") VALUES
(1, 1), (2, 2),
(3, 2), (4, 3),
(5, 3), (6, 9), (7, 12),
(8, 1), (9, 3),
(10, 2), (11, 5),
(12, 4), (13, 10),
(14, 5), (15, 8),
(16, 6), (17, 7),
(18, 7), (19, 11),
(20, 1), (21, 2),
(22, 1), (23, 16),
(24, 15), (25, 13),
(26, 14), (27, 18),
(28, 17), (29, 9),
(30, 5), (31, 16);

INSERT INTO "monsters" ("id", "name", "hp", "defense", "attack", "id_dropable") VALUES
(1, 'Goblin', 50, 5, 10, 1),
(2, 'Orc', 120, 8, 20, 3),
(3, 'Dragon', 300, 20, 35, 5),
(4, 'Zombie', 70, 6, 12, 8),
(5, 'Troll', 200, 15, 25, 10),
(6, 'Spectre', 100, 10, 18, 12),
(7, 'Golem', 250, 25, 30, 14),
(8, 'Vampire', 150, 12, 22, 16),
(9, 'Loup-Garou', 180, 18, 28, 18),
(10, 'Squelette', 90, 7, 15, 20),
(11, 'Araignée géante', 80, 6, 14, 22),
(12, 'Minotaure', 220, 16, 27, 24),
(13, 'Liche', 200, 14, 32, 26),
(14, 'Hydre', 280, 19, 33, 28),
(15, 'Gargouille', 160, 22, 20, 30);

INSERT INTO "vagues" ("id", "start_number", "end_number", "id_monsters") VALUES
(1, 1, 5, 1),
(2, 1, 5, 2),
(3, 6, 10, 4),
(4, 6, 10, 10),
(5, 11, 15, 5),
(6, 11, 15, 6),
(7, 16, 20, 7),
(8, 16, 20, 8),
(9, 21, 25, 9),
(10, 26, 30, 3);

INSERT INTO "difficulty" ("id", "lap", "health_multiplier", "attack_multiplier", "defense_multiplier", "item_mutiplier") VALUES
(1, 1, 1.0, 1.0, 1.0, 1.0),
(2, 2, 1.2, 1.1, 1.1, 1.0),
(3, 3, 1.5, 1.3, 1.2, 1.0),
(4, 4, 1.8, 1.5, 1.35, 1.1),
(5, 5, 2.2, 1.8, 1.5, 1.2),
(6, 6, 2.7, 2.1, 1.7, 1.3),
(7, 7, 3.3, 2.5, 1.9, 1.4),
(8, 8, 4.0, 3.0, 2.2, 1.5),
(9, 9, 5.0, 3.6, 2.5, 1.6),
(10, 10, 6.0, 4.2, 2.8, 1.8);

INSERT INTO "scores" ("id", "player_name", "score") VALUES
(1, 'Player1', 100),
(2, 'Player2', 200),
(3, 'Player3', 150);

INSERT INTO "saves" ("id", "player_name", "score", "vague_actuelle", "monster_team", "id_inventaire", "team") VALUES
(1, 'Player1', 100, 1, 1, 1, 1),
(2, 'Player2', 200, 1, 2, 2, 2),
(3, 'Player3', 150, 1, 3, 3, 3);

INSERT INTO "equipement_actuel" ("id", "id_item") VALUES
(1, 2), (2, 3), (3, 4), (4, 6), (5, 5),
(6, 17), (7, 7), (8, 8), (9, 16), (10, 11);

INSERT INTO "persos_actuel" ("id", "id_equipement", "id_team", "name", "hp") VALUES
(1, 1, 1, 'Guerrier', 100),
(2, 3, 1, 'Mage', 80),
(3, 4, 1, 'Archer', 90),
(4, 5, 2, 'Paladin', 110),
(5, 6, 2, 'Sorcier', 60),
(6, 7, 2, 'Voleur', 85),
(7, 8, 3, 'Chevalier', 120),
(8, 10, 3, 'Druide', 90);

INSERT INTO "monster_actuel" ("id", "id_team_monster", "name", "hp") VALUES
(1, 1, 'Goblin', 50),
(2, 1, 'Orc', 120),
(3, 2, 'Troll', 150),
(4, 2, 'Spectre', 100),
(5, 3, 'Zombie', 70),
(6, 3, 'Squelette', 45);

INSERT INTO "inventaire" ("id", "id-item") VALUES
(1, 1),
(2, 13),
(3, 1);

