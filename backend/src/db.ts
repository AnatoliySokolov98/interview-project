import Database from 'better-sqlite3'
import path from 'path'
import { fileURLToPath } from 'url'

const __dirname = path.dirname(fileURLToPath(import.meta.url))
const dbPath = path.join(__dirname, '..', 'data', 'pokemon.db')

export const db = new Database(dbPath)

export function initDb() {
  db.exec(`
    CREATE TABLE IF NOT EXISTS types (
      id INTEGER PRIMARY KEY,
      name TEXT NOT NULL UNIQUE
    );

    CREATE TABLE IF NOT EXISTS locations (
      id INTEGER PRIMARY KEY,
      name TEXT NOT NULL,
      region TEXT NOT NULL
    );

    CREATE TABLE IF NOT EXISTS abilities (
      id INTEGER PRIMARY KEY,
      name TEXT NOT NULL UNIQUE,
      description TEXT
    );

    CREATE TABLE IF NOT EXISTS pokemon (
      id INTEGER PRIMARY KEY,
      name TEXT NOT NULL UNIQUE,
      type1_id INTEGER NOT NULL REFERENCES types(id),
      type2_id INTEGER REFERENCES types(id),
      location_id INTEGER REFERENCES locations(id),
      hp INTEGER NOT NULL,
      attack INTEGER NOT NULL,
      defense INTEGER NOT NULL,
      speed INTEGER NOT NULL,
      generation INTEGER NOT NULL
    );

    CREATE TABLE IF NOT EXISTS pokemon_abilities (
      pokemon_id INTEGER NOT NULL REFERENCES pokemon(id),
      ability_id INTEGER NOT NULL REFERENCES abilities(id),
      is_hidden INTEGER NOT NULL DEFAULT 0,
      PRIMARY KEY (pokemon_id, ability_id)
    );
  `)
}
