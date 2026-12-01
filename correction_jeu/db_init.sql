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

-- Seed data
PRAGMA foreign_keys = OFF;

INSERT OR IGNORE INTO "characters" ("id", "name", "hp", "defense", "attack") VALUES
	(1, 'Aventurier', 100, 10, 15),
	(2, 'Gardien', 130, 18, 10),
	(3, 'Arcaniste', 80, 6, 22),
	(4, 'Assassin', 85, 7, 26),
	(5, 'Paladin', 145, 22, 12),
	(6, 'Ranger', 95, 9, 20),
	(7, 'Berserker', 115, 8, 28),
	(8, 'Prêtre', 90, 12, 14),
	(9, 'Nécromancien', 75, 5, 24),
	(10, 'Dueliste', 105, 14, 19);

INSERT OR IGNORE INTO "monsters" ("id", "name", "hp", "defense", "attack", "id_dropable") VALUES
	(1, 'Slime', 30, 2, 5, 1),
	(2, 'Gobelin', 55, 5, 9, 2),
	(3, 'Dragonnet', 120, 12, 18, 3),
	(4, 'Squelette', 45, 4, 8, 4),
	(5, 'Orc', 85, 10, 14, 5),
	(6, 'Harpie', 65, 6, 16, 6),
	(7, 'Golem', 180, 25, 13, 7),
	(8, 'Spectre', 70, 8, 19, 8),
	(9, 'Loup noir', 50, 5, 12, 9),
	(10, 'Mage corrompu', 95, 7, 24, 10),
	(11, 'Troll des marais', 210, 18, 22, 11),
	(12, 'Dragon ancien', 350, 32, 38, 12);

INSERT OR IGNORE INTO "items" ("id", "name", "item_type", "rarity", "consumable", "id_effect") VALUES
	(1, 'Potion de soin', 'consommable', 'commun', 1, 1),
	(2, 'Élixir puissant', 'consommable', 'rare', 1, 2),
	(3, 'Épée rouillée', 'arme', 'commun', 0, 3),
	(4, 'Potion mineure', 'consommable', 'commun', 1, 4),
	(5, 'Arc en bois', 'arme', 'commun', 0, 5),
	(6, 'Armure légère', 'armure', 'rare', 0, 6),
	(7, 'Talisman de force', 'accessoire', 'rare', 0, 7),
	(8, 'Bague de sagesse', 'accessoire', 'épique', 0, 8),
	(9, 'Épée flamboyante', 'arme', 'épique', 0, 9),
	(10, 'Bouclier runique', 'armure', 'épique', 0, 10),
	(11, 'Grande potion', 'consommable', 'rare', 1, 11),
	(12, 'Dague empoisonnée', 'arme', 'rare', 0, 12);

INSERT OR IGNORE INTO "effect" ("id", "name", "values") VALUES
	(1, 'Soin', 25),
	(2, 'Soin majeur', 60),
	(3, 'Bonus d’attaque', 5),
	(4, 'Soin mineur', 10),
	(5, 'Bonus d’agilité', 4),
	(6, 'Bonus de défense', 8),
	(7, 'Bonus de force', 7),
	(8, 'Bonus d’intelligence', 10),
	(9, 'Bonus d’attaque feu', 18),
	(10, 'Bonus de défense runique', 15),
	(11, 'Soin supérieur', 100),
	(12, 'Dégâts empoisonnés', 12);

INSERT OR IGNORE INTO "difficulty" ("id", "lap", "health_multiplier", "attack_multiplier", "defense_multiplier", "item_mutiplier") VALUES
	(1, 1, 100, 100, 100, 100),
	(2, 5, 125, 115, 110, 90),
	(3, 10, 160, 140, 125, 80),
	(4, 15, 200, 165, 145, 75),
	(5, 20, 250, 195, 170, 65),
	(6, 30, 320, 235, 205, 55),
	(7, 40, 400, 280, 240, 45);

INSERT OR IGNORE INTO "rarities" ("id", "name", "drop_rate") VALUES
	(1, 'commun', 0.60),
	(2, 'rare', 0.30),
	(3, 'épique', 0.10),
	(4, 'légendaire', 0.02),
	(5, 'mythique', 0.005);

INSERT OR IGNORE INTO "saves" ("id", "player_name", "score", "vague_actuelle", "monster_team", "id_inventaire", "team") VALUES
	(1, 'Joueur', 0, 1, 1, 1, 1),
	(2, 'Nora', 850, 4, 2, 2, 2),
	(3, 'Lyra', 2450, 7, 3, 3, 3),
	(4, 'Théo', 5100, 10, 4, 4, 4),
	(5, 'Astra', 9800, 15, 5, 5, 5),
	(6, 'Kael', 12600, 18, 6, 6, 6);

INSERT OR IGNORE INTO "persos_actuel" ("id", "id_equipement", "id_team", "name", "hp") VALUES
	(1, 1, 1, 'Aventurier', 100),
	(2, 2, 2, 'Gardien', 130),
	(3, 3, 2, 'Arcaniste', 80),
	(4, 4, 3, 'Ranger', 95),
	(5, 5, 3, 'Prêtre', 90),
	(6, 6, 4, 'Paladin', 145),
	(7, 7, 5, 'Assassin', 85),
	(8, 8, 5, 'Dueliste', 105),
	(9, 9, 6, 'Berserker', 115),
	(10, 10, 6, 'Nécromancien', 75);

INSERT OR IGNORE INTO "equipement_actuel" ("id", "id_item") VALUES
	(1, 3),
	(2, 6),
	(3, 8),
	(4, 5),
	(5, 1),
	(6, 10),
	(7, 12),
	(8, 9),
	(9, 7),
	(10, 4);

INSERT OR IGNORE INTO "monster_actuel" ("id", "id_team_monster", "name", "hp") VALUES
	(1, 1, 'Slime', 30),
	(2, 1, 'Gobelin', 55),
	(3, 2, 'Squelette', 45),
	(4, 2, 'Harpie', 65),
	(5, 3, 'Orc', 85),
	(6, 3, 'Spectre', 70),
	(7, 4, 'Golem', 180),
	(8, 4, 'Mage corrompu', 95),
	(9, 5, 'Troll des marais', 210),
	(10, 6, 'Dragon ancien', 350);

INSERT OR IGNORE INTO "inventaire" ("id", "id-item") VALUES
	(1, 1),
	(1, 3),
	(2, 2),
	(2, 4),
	(3, 5),
	(3, 6),
	(4, 7),
	(4, 8),
	(5, 9),
	(5, 11),
	(6, 10),
	(6, 12);

INSERT OR IGNORE INTO "scores" ("id", "player_name", "score") VALUES
	(1, 'Joueur', 0),
	(2, 'Champion', 1250),
	(3, 'Nora', 850),
	(4, 'Lyra', 2450),
	(5, 'Théo', 5100),
	(6, 'Astra', 9800),
	(7, 'Kael', 12600),
	(8, 'Raven', 15450),
	(9, 'Luna', 18900),
	(10, 'Orion', 22000),
	(11, 'Zephyr', 27450),
	(12, 'Morgane', 31200);

INSERT OR IGNORE INTO "dropable" ("id", "id_item") VALUES
	(1, 1),
	(2, 2),
	(3, 3),
	(4, 4),
	(5, 5),
	(6, 6),
	(7, 7),
	(8, 8),
	(9, 9),
	(10, 10),
	(11, 11),
	(12, 12);

INSERT OR IGNORE INTO "vagues" ("id", "start_number", "end_number", "id_monsters") VALUES
	(1, 1, 3, 1),
	(2, 4, 6, 2),
	(3, 7, 9, 3),
	(4, 10, 12, 4),
	(5, 13, 15, 5),
	(6, 16, 18, 6),
	(7, 19, 21, 7),
	(8, 22, 24, 8),
	(9, 25, 27, 9),
	(10, 28, 30, 10),
	(11, 31, 33, 11),
	(12, 34, 36, 12);

PRAGMA foreign_keys = ON;
