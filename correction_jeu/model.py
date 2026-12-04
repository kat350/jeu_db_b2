"""Couche d'accès aux données MongoDB (DTO + requêtes).

Les classes de ce fichier représentent les documents stockés en base.
Les classes de jeu (game_classes.py) sont construites à partir de ces DTO.
"""
from dataclasses import dataclass
from typing import Dict, List, Any, Optional, TYPE_CHECKING
import sqlite3

#Connect to the SQLite database (or create it if it doesn't exist)
conn = sqlite3.connect('db.db')
cursor = conn.cursor()

if TYPE_CHECKING:
    from game_classes import Enemy, Equipable, Consumable

@dataclass
class CharacterDB:
    name: str
    hp: int
    defense: int
    attack: int

    def __dict__(self):
        return {
            "name": self.name,
            "hp": self.hp,
            "defense": self.defense,
            "attack": self.attack
        }

    @classmethod
    def from_dict(cls, data: Dict[str, Any]) -> "CharacterDB":
        return cls(
            name=data["name"],
            hp=data["hp"],
            defense=data["defense"],
            attack=data["attack"]
        )

    @classmethod
    def find_by_name(cls, cursor, name: str) -> Optional["CharacterDB"]:
        cursor.execute("SELECT * FROM characters WHERE name = ?", (name,))
        result = cursor.fetchone()
        return cls.from_dict({
            "name": result[1],
            "hp": result[2],
            "defense": result[3],
            "attack": result[4]
        }) if result else None

    @classmethod
    def find_all(cls, cursor) -> List["CharacterDB"]:
        cursor.execute("SELECT * FROM characters")
        results = cursor.fetchall()
        return [cls.from_dict({
            "name": result[1],
            "hp": result[2],
            "defense": result[3],
            "attack": result[4]
        }) for result in results]


@dataclass
class MonsterDB:
    name: str
    hp: int
    defense: int
    attack: int
    dropable: List["Item"]

    def __dict__(self):
        return {
            "name": self.name,
            "hp": self.hp,
            "defense": self.defense,
            "attack": self.attack,
            "dropable": [item.name for item in self.dropable]
        }

    @classmethod
    def from_dict(cls, cursor, data: Dict) -> "MonsterDB":
        return cls(
            name=data["name"],
            hp=data["hp"],
            defense=data["defense"],
            attack=data["attack"],
            dropable=[Item.get_from_name(cursor, item_name)
                    for item_name in data.get("dropable", [])]
        )

    @staticmethod
    def fetch_dropable_items(cursor, item_id):
        if item_id is None:
            return {}
        cursor.execute("SELECT dropable.id, items.name FROM dropable JOIN items ON dropable.id_item = items.id WHERE dropable.id = ?", (item_id,))
        results = cursor.fetchall()
        dropable_dict = {}
        for monster_id, item_name in results:
            if monster_id not in dropable_dict:
                dropable_dict[monster_id] = []
            dropable_dict[monster_id].append(item_name)
        return dropable_dict 


    @classmethod
    def find_by_id(cls, cursor, monster_id: int) -> Optional["MonsterDB"]:
        cursor.execute("SELECT id_dropable, name, hp, defense, attack FROM monsters WHERE id = ?", (monster_id,))
        result = cursor.fetchall()
        if not result:
            return None
        return cls.from_dict(cursor, {
            "name": result[1],
            "hp": result[2],
            "defense": result[3],
            "attack": result[4],
            "dropable": cls.fetch_dropable_items(cursor,result[0])
        }) if result else None

    @classmethod
    def find_all(cls, cursor) -> List["MonsterDB"]:
        cursor.execute("SELECT * FROM monsters")
        results = cursor.fetchone()
        dropable_dict = cls.fetch_dropable_items(cursor, results[6]) # Dictionary to store dropable items for each monster

        return [cls.from_dict(cursor, {
            "name": result[1],
            "hp": result[2],
            "defense": result[3],
            "attack": result[4],
            "dropable": dropable_dict
        }) for result in results]

    @classmethod
    def find_by_name(cls, cursor, name: str) -> Optional["MonsterDB"]:
        cursor.execute("SELECT * FROM monsters WHERE name = ?", (name,))
        result = cursor.fetchone()
        return cls.from_dict(cursor, {
            "name": result[1],
            "hp": result[2],
            "defense": result[3],
            "attack": result[4],
            "dropable": cls.fetch_dropable_items(cursor, result[6]).get(result[0], [])
        }) if result else None

    def to_enemy(self, cursor, difficulty: "Difficulty") -> "Enemy":
        """Construit un ennemi de jeu avec les multiplicateurs du lap appliqués."""
        from game_classes import Enemy

        hp = int(self.hp * difficulty.health_multiplier)
        return Enemy(
            name=self.name,
            hp=hp,
            max_hp=hp,
            attack=int(self.attack * difficulty.attack_multiplier),
            defense=int(self.defense * difficulty.defense_multiplier),
            dropables=[item.to_game_item(cursor, difficulty.item_multiplier)
                       for item in self.dropable]
        )


@dataclass
class ScoreDB:
    player_name: str
    score: int

    def __dict__(self):
        return {
            "player_name": self.player_name,
            "score": self.score
        }

    @classmethod
    def from_dict(cls, data: Dict[str, Any]) -> "ScoreDB":
        return cls(player_name=data["player_name"], score=data["score"])

    @classmethod
    def get_leaderboard(cls, cursor, limit: int = 10) -> List["ScoreDB"]:
        cursor.execute("SELECT * FROM scores ORDER BY score DESC LIMIT ?", (limit,))
        results = cursor.fetchall()
        return [cls.from_dict({"player_name": result[0], "score": result[1]}) for result in results]

    def save(self, cursor) -> None:
        cursor.execute("INSERT INTO scores (player_name, score) VALUES (?, ?)",
                       (self.player_name, self.score))


@dataclass
class CharacterSaveDB:
    name: str
    hp: int
    equipement: List["Item"]

    def __dict__(self):
        return {
            "name": self.name,
            "hp": self.hp,
            "equipement": [item.name for item in self.equipement]
        }

    @classmethod
    def from_dict(cls, cursor, data: Dict[str, Any]) -> "CharacterSaveDB":
        return cls(
            name=data["name"],
            hp=data["hp"],
            equipement=[Item.get_from_name(cursor, item_name)
                        for item_name in data.get("equipement", [])]
        )


@dataclass
class MonsterSaveDB:
    name: str
    hp: int

    def __dict__(self):
        return {
            "name": self.name,
            "hp": self.hp
        }

    @classmethod
    def from_dict(cls, cursor, data: Dict[str, Any]) -> "MonsterSaveDB":
        return cls(name=data["name"], hp=data["hp"])


@dataclass
class SaveDB:
    player_name: str
    score: int
    equipe: List[CharacterSaveDB]
    monsters: List[MonsterSaveDB]
    inventaire: List["Item"]
    vague_actuelle: int = 1

    def __dict__(self):
        return {
            "player_name": self.player_name,
            "score": self.score,
            "vague_actuelle": self.vague_actuelle,
            "equipe": [char.__dict__() for char in self.equipe],
            "monsters": [mon.__dict__() for mon in self.monsters],
            "inventaire": [item.name for item in self.inventaire]
        }

    @classmethod
    def from_dict(cls, cursor, data: Dict[str, Any]) -> "SaveDB":
        return cls(
            player_name=data["player_name"],
            score=data.get("score", 0),
            vague_actuelle=data.get("vague_actuelle", 1),
            equipe=[CharacterSaveDB.from_dict(cursor, char)
                    for char in data.get("equipe", [])],
            monsters=[MonsterSaveDB.from_dict(cursor, mon)
                      for mon in data.get("monsters", [])],
            inventaire=[Item.get_from_name(cursor, item_name)
                        for item_name in data.get("inventaire", [])]
        )

    @classmethod
    def find_all(cls, cursor) -> List["SaveDB"]:
        cursor.execute("SELECT * FROM saves ORDER BY player_name ASC")
        results = cursor.fetchall()
        return [cls.from_dict(cursor, {"player_name": result[0], "score": result[1], "vague_actuelle": result[2]}) for result in results]

    @classmethod
    def find_by_player(cls, cursor, player_name: str) -> Optional["SaveDB"]:
        cursor.execute("SELECT * FROM saves WHERE player_name = ?", (player_name,))
        result = cursor.fetchone()
        return cls.from_dict(cursor, {"player_name": result[0], "score": result[1], "vague_actuelle": result[2]}) if result else None

    def save(self, cursor) -> None:
        # Une seule sauvegarde par joueur : on écrase l'ancienne
        cursor.execute(
            "REPLACE INTO saves (player_name, score, vague_actuelle) VALUES (?, ?, ?)",
            (self.player_name, self.score, self.vague_actuelle)
        )

    @classmethod
    def delete(cls, cursor, player_name: str) -> None:
        cursor.execute("DELETE FROM saves WHERE player_name = ?", (player_name,))


@dataclass
class Item:
    name: str
    item_type: str
    rarity: str
    effect: Dict[str, int]
    consumable: bool

    def __dict__(self):
        return {
            "name": self.name,
            "item_type": self.item_type,
            "rarity": self.rarity,
            "effect": self.effect,
            "consumable": self.consumable
        }

    @classmethod
    def from_dict(cls, cursor, data: Dict[str, Any]) -> "Item":
        return cls(
            name=data["name"],
            item_type=data["item_type"],
            rarity=data["rarity"],
            effect=data["effect"],
            consumable=data["consumable"]
        )

    @classmethod
    def get_drop_rate(cls, cursor, rarity: str) -> float:
        cursor.execute("SELECT drop_rate FROM rarities WHERE name = ?", (rarity,))
        rarity_record = cursor.fetchone()
        if rarity_record is None:
            raise ValueError(f"Rareté inconnue : {rarity}")
        return float(rarity_record[0])

    @classmethod
    def get_from_name(cls, cursor, name: str) -> "Item":
        cursor.execute("SELECT * FROM items WHERE name = ?", (name,))
        item_data = cursor.fetchone()
        if item_data is None:
            raise ValueError(f"Item inconnu : {name}")
        return cls.from_dict(cursor, {
            "name": item_data[0],
            "item_type": item_data[1],
            "rarity": item_data[2],
            "effect": eval(item_data[3]),
            "consumable": bool(item_data[4])
        })

    @classmethod
    def fetch_dropable_item_by_id(cls, cursor, item_id: int) -> List[str]:
        cursor.execute("SELECT items.name, items.item_type, items.rarity, items.effect, items.consumable FROM dropable JOIN items ON dropable.id_item = items.id WHERE id_dropable = ?", (item_id,))
        items = cursor.fetchall()
        # transformer la liste de tuples en liste de Item
        items_list = [cls.from_dict(cursor, {
            "name": item[0],
            "item_type": item[1],
            "rarity": item[2],
            "effect": eval(item[3]),
            "consumable": bool(item[4])
        }) for item in items]

        return items_list

    def to_game_item(self, cursor, item_multiplier: float = 1.0) -> "Equipable | Consumable":
        from game_classes import Consumable, Equipable

        item_class = Consumable if self.consumable else Equipable
        drop_rate = min(1.0, Item.get_drop_rate(
            cursor, self.rarity) * item_multiplier)
        return item_class(
            name=self.name,
            item_type=self.item_type,
            stats=dict(self.effect),
            drop_rate=drop_rate,
            rarity=self.rarity
        )


@dataclass
class VagueDB:
    start_number: int
    end_number: int
    monsters: List[MonsterDB]

    def __dict__(self):
        return {
            "start_number": self.start_number,
            "end_number": self.end_number,
            "monsters": [mon.__dict__() for mon in self.monsters]
        }

    @classmethod
    def find_wave_number(cls, cursor, vague_actuelle: int) -> int:
        """Ramène le numéro de vague dans [1, max_wave] (les vagues bouclent à chaque lap)."""
        max_wave = cls._get_max_wave(cursor)
        return (vague_actuelle - 1) % max_wave + 1

    @classmethod
    def get_lap(cls, cursor, vague_actuelle: int) -> int:
        return (vague_actuelle - 1) // cls._get_max_wave(cursor) + 1

    @classmethod
    def get_wave(cls, cursor, vague_bornee: int) -> Dict[str, Any]:
        cursor.execute(
            "SELECT start_number, end_number, id_monsters FROM vagues WHERE start_number <= ? AND end_number >= ?",
            (vague_bornee, vague_bornee)
        )
        wave = cursor.fetchall()
        if not wave:
            raise ValueError(f"Aucune vague trouvée pour le numéro {vague_bornee}")
        monsters = []

        for record in wave:
            monster = MonsterDB.find_by_id(cursor, record[2])
            if monster:
                monsters.append(monster)

        return {
            "start_number": wave[0][0],
            "end_number": wave[0][1],
            "monsters": [mon.__dict__() for mon in monsters]

        }

    @classmethod
    def get_enemies(cls, cursor, vague_bornee: int, lap: int) -> List["Enemy"]:
        wave = cls.get_wave(cursor, vague_bornee)
        difficulty = Difficulty.get_difficulty(cursor, lap)
        possible_monsters = [MonsterDB.from_dict(cursor, mon)
                             for mon in wave.get("monsters", [])]
        return [mon.to_enemy(cursor, difficulty) for mon in possible_monsters]

    @classmethod
    def _get_max_wave(cls, cursor) -> int:
        cursor.execute("SELECT end_number FROM vagues ORDER BY end_number DESC LIMIT 1")
        max_wave_record = cursor.fetchone()
        if max_wave_record is None:
            raise ValueError(
                "Impossible de déterminer le nombre maximum de vagues")
        return max_wave_record[0]


@dataclass
class Difficulty:
    lap: int
    health_multiplier: float
    attack_multiplier: float
    defense_multiplier: float
    item_multiplier: float

    def __dict__(self):
        return {
            "lap": self.lap,
            "health_multiplier": self.health_multiplier,
            "attack_multiplier": self.attack_multiplier,
            "defense_multiplier": self.defense_multiplier,
            "item_multiplier": self.item_multiplier
        }

    @classmethod
    def from_dict(cls, data: Dict[str, Any]) -> "Difficulty":
        return cls(
            lap=data["lap"],
            health_multiplier=data["health_multiplier"],
            attack_multiplier=data["attack_multiplier"],
            defense_multiplier=data["defense_multiplier"],
            item_multiplier=data["item_multiplier"]
        )

    @classmethod
    def get_difficulty(cls, cursor, lap: int) -> "Difficulty":
        cursor.execute("SELECT * FROM difficulty WHERE lap = ?", (lap,))
        diff_record = cursor.fetchone()
        if diff_record is None:
            # Au-delà du dernier lap défini, on garde la difficulté maximale
            cursor.execute("SELECT * FROM difficulty ORDER BY lap DESC LIMIT 1")
            diff_record = cursor.fetchone()
        if diff_record is None:
            raise ValueError(
                f"Impossible de trouver la difficulté pour le LAP {lap}")
        return cls(
            lap=diff_record[0],
            health_multiplier=diff_record[1],
            attack_multiplier=diff_record[2],
            defense_multiplier=diff_record[3],
            item_multiplier=diff_record[4]
        )


@dataclass
class Rarity:
    name: str
    drop_rate: float

    def __dict__(self):
        return {
            "name": self.name,
            "drop_rate": self.drop_rate
        }