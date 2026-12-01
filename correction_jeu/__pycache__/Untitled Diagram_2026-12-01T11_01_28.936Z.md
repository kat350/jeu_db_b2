# Untitled Diagram documentation
## Summary

- [Introduction](#introduction)
- [Database Type](#database-type)
- [Table Structure](#table-structure)
	- [characters](#characters)
	- [monsters](#monsters)
	- [items](#items)
	- [effect](#effect)
	- [difficulty](#difficulty)
	- [rarities](#rarities)
	- [saves](#saves)
	- [persos_actuel](#persos_actuel)
	- [equipement_actuel](#equipement_actuel)
	- [monster_actuel](#monster_actuel)
	- [inventaire](#inventaire)
	- [scores](#scores)
	- [dropable](#dropable)
- [Relationships](#relationships)
- [Database Diagram](#database-diagram)

## Introduction

## Database type

- **Database system:** SQLite
## Table structure

### characters

| Name        | Type         | Settings                       | References | Note |
| ----------- | ------------ | ------------------------------ | ---------- | ---- |
| **id**      | INTEGER      | 🔑 PK, not null, autoincrement |            |      |
| **name**    | VARCHAR(255) | null                           |            |      |
| **hp**      | INTEGER      | null                           |            |      |
| **defense** | INTEGER      | null                           |            |      |
| **attack**  | INTEGER      | null                           |            |      | 


### monsters

| Name            | Type         | Settings                       | References | Note |
| --------------- | ------------ | ------------------------------ | ---------- | ---- |
| **id**          | INTEGER      | 🔑 PK, not null, autoincrement |            |      |
| **name**        | VARCHAR(255) | null                           |            |      |
| **hp**          | INTEGER      | null                           |            |      |
| **defense**     | INTEGER      | null                           |            |      |
| **attack**      | INTEGER      | null                           |            |      |
| **id_dropable** | INTEGER      | null                           |            |      | 


### items

| Name           | Type         | Settings                       | References | Note |
| -------------- | ------------ | ------------------------------ | ---------- | ---- |
| **id**         | INTEGER      | 🔑 PK, not null, autoincrement |            |      |
| **name**       | VARCHAR(255) | null                           |            |      |
| **item_type**  | VARCHAR(255) | null                           |            |      |
| **rarity**     | VARCHAR(255) | null                           |            |      |
| **consumable** | BOOLEAN      | null                           |            |      |
| **id_effect**  | INTEGER      | null                           |            |      | 


### effect

| Name       | Type         | Settings                       | References         | Note |
| ---------- | ------------ | ------------------------------ | ------------------ | ---- |
| **id**     | INTEGER      | 🔑 PK, not null, autoincrement | fk_effect_id_items |      |
| **name**   | VARCHAR(255) | null                           |                    |      |
| **values** | INTEGER      | null                           |                    |      | 


### difficulty

| Name                   | Type    | Settings                       | References | Note |
| ---------------------- | ------- | ------------------------------ | ---------- | ---- |
| **id**                 | INTEGER | 🔑 PK, not null, autoincrement |            |      |
| **lap**                | INTEGER | null                           |            |      |
| **health_multiplier**  | INTEGER | null                           |            |      |
| **attack_multiplier**  | INTEGER | null                           |            |      |
| **defense_multiplier** | INTEGER | null                           |            |      |
| **item_mutiplier**     | INTEGER | null                           |            |      | 


### rarities

| Name          | Type         | Settings                       | References | Note |
| ------------- | ------------ | ------------------------------ | ---------- | ---- |
| **id**        | INTEGER      | 🔑 PK, not null, autoincrement |            |      |
| **name**      | VARCHAR(255) | null                           |            |      |
| **drop_rate** | NUMERIC      | null                           |            |      | 


### saves

| Name               | Type         | Settings                       | References                                 | Note |
| ------------------ | ------------ | ------------------------------ | ------------------------------------------ | ---- |
| **id**             | INTEGER      | 🔑 PK, not null, autoincrement |                                            |      |
| **player_name**    | VARCHAR(255) | null                           |                                            |      |
| **score**          | INTEGER      | null                           |                                            |      |
| **vague_actuelle** | INTEGER      | null                           |                                            |      |
| **monster_team**   | INTEGER      | null                           | fk_saves_id_monsters_equipe_monster_actuel |      |
| **id_inventaire**  | INTEGER      | null                           |                                            |      |
| **team**           | INTEGER      | null                           |                                            |      | 


### persos_actuel

| Name              | Type         | Settings                       | References                                      | Note |
| ----------------- | ------------ | ------------------------------ | ----------------------------------------------- | ---- |
| **id**            | INTEGER      | 🔑 PK, not null, autoincrement |                                                 |      |
| **id_equipement** | INTEGER      | null                           | fk_perso_actuel_id_equipement_equipement_actuel |      |
| **id_team**       | INTEGER      | null                           | fk_persos_actuel_id_team_saves                  |      |
| **name**          | VARCHAR(255) | null                           |                                                 |      |
| **hp**            | INTEGER      | null                           |                                                 |      | 


### equipement_actuel

| Name        | Type    | Settings                       | References                         | Note |
| ----------- | ------- | ------------------------------ | ---------------------------------- | ---- |
| **id**      | INTEGER | 🔑 PK, not null, autoincrement |                                    |      |
| **id_item** | INTEGER | null                           | fk_equipement_actuel_id_item_items |      | 


### monster_actuel

| Name                | Type         | Settings                       | References | Note |
| ------------------- | ------------ | ------------------------------ | ---------- | ---- |
| **id**              | INTEGER      | 🔑 PK, not null, autoincrement |            |      |
| **id_team_monster** | INTEGER      | null                           |            |      |
| **name**            | VARCHAR(255) | null                           |            |      |
| **hp**              | INTEGER      | null                           |            |      | 


### inventaire

| Name        | Type    | Settings                       | References                  | Note |
| ----------- | ------- | ------------------------------ | --------------------------- | ---- |
| **id**      | INTEGER | 🔑 PK, not null, autoincrement | fk_inventaire_id_saves      |      |
| **id-item** | INTEGER | null                           | fk_inventaire_id-item_items |      | 


### scores

| Name            | Type         | Settings                       | References | Note |
| --------------- | ------------ | ------------------------------ | ---------- | ---- |
| **id**          | INTEGER      | 🔑 PK, not null, autoincrement |            |      |
| **player_name** | VARCHAR(255) | null                           |            |      |
| **score**       | INTEGER      | null                           |            |      | 


### dropable

| Name        | Type    | Settings                       | References              | Note |
| ----------- | ------- | ------------------------------ | ----------------------- | ---- |
| **id**      | INTEGER | 🔑 PK, not null, autoincrement | fk_dropable_id_monsters |      |
| **id_item** |         | null                           |                         |      | 


## Relationships

- **persos_actuel to equipement_actuel**: many_to_one
- **equipement_actuel to items**: many_to_one
- **persos_actuel to saves**: one_to_one
- **saves to monster_actuel**: one_to_one
- **inventaire to items**: many_to_one
- **inventaire to saves**: one_to_many
- **dropable to monsters**: one_to_many
- **effect to items**: one_to_many

## Database Diagram

```mermaid
erDiagram
	persos_actuel }o--|| equipement_actuel : references
	equipement_actuel }o--|| items : references
	persos_actuel ||--|| saves : references
	saves ||--|| monster_actuel : references
	inventaire }o--|| items : references
	inventaire ||--o{ saves : references
	dropable ||--o{ monsters : references
	effect ||--o{ items : references

	characters {
		INTEGER id
		VARCHAR(255) name
		INTEGER hp
		INTEGER defense
		INTEGER attack
	}

	monsters {
		INTEGER id
		VARCHAR(255) name
		INTEGER hp
		INTEGER defense
		INTEGER attack
		INTEGER id_dropable
	}

	items {
		INTEGER id
		VARCHAR(255) name
		VARCHAR(255) item_type
		VARCHAR(255) rarity
		BOOLEAN consumable
		INTEGER id_effect
	}

	effect {
		INTEGER id
		VARCHAR(255) name
		INTEGER values
	}

	difficulty {
		INTEGER id
		INTEGER lap
		INTEGER health_multiplier
		INTEGER attack_multiplier
		INTEGER defense_multiplier
		INTEGER item_mutiplier
	}

	rarities {
		INTEGER id
		VARCHAR(255) name
		NUMERIC drop_rate
	}

	saves {
		INTEGER id
		VARCHAR(255) player_name
		INTEGER score
		INTEGER vague_actuelle
		INTEGER monster_team
		INTEGER id_inventaire
		INTEGER team
	}

	persos_actuel {
		INTEGER id
		INTEGER id_equipement
		INTEGER id_team
		VARCHAR(255) name
		INTEGER hp
	}

	equipement_actuel {
		INTEGER id
		INTEGER id_item
	}

	monster_actuel {
		INTEGER id
		INTEGER id_team_monster
		VARCHAR(255) name
		INTEGER hp
	}

	inventaire {
		INTEGER id
		INTEGER id-item
	}

	scores {
		INTEGER id
		VARCHAR(255) player_name
		INTEGER score
	}

	dropable {
		INTEGER id
		 id_item
	}
```