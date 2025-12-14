import { readFileSync } from 'fs'
import path from 'path'
import { fileURLToPath } from 'url'
import { db, initDb } from './db.js'

const __dirname = path.dirname(fileURLToPath(import.meta.url))

// Initialize tables
initDb()

// Clear existing data
db.exec(`
  DELETE FROM pokemon_abilities;
  DELETE FROM pokemon;
  DELETE FROM abilities;
  DELETE FROM locations;
  DELETE FROM types;
`)

// Read and convert the PostgreSQL seed file
const seedPath = path.join(__dirname, '..', '..', 'db.seed.sql')
let sql = readFileSync(seedPath, 'utf-8')

// Extract just the INSERT statements and convert to SQLite
const lines = sql.split('\n')
const insertStatements: string[] = []
let currentStatement = ''

for (const line of lines) {
  const trimmed = line.trim()

  // Skip comments, DROP, CREATE, SELECT statements
  if (trimmed.startsWith('--') ||
      trimmed.startsWith('DROP') ||
      trimmed.startsWith('CREATE') ||
      trimmed.startsWith('SELECT')) {
    continue
  }

  // Collect INSERT statements
  if (trimmed.startsWith('INSERT') || currentStatement) {
    currentStatement += line + '\n'
    if (trimmed.endsWith(';')) {
      // Convert PostgreSQL booleans to SQLite integers
      let converted = currentStatement
        .replace(/\bfalse\b/g, '0')
        .replace(/\btrue\b/g, '1')
      insertStatements.push(converted)
      currentStatement = ''
    }
  }
}

// Execute all inserts
for (const stmt of insertStatements) {
  try {
    db.exec(stmt)
  } catch (err) {
    console.error('Failed statement:', stmt.slice(0, 100))
    throw err
  }
}

// Count results
const counts = {
  types: db.prepare('SELECT COUNT(*) as count FROM types').get() as { count: number },
  locations: db.prepare('SELECT COUNT(*) as count FROM locations').get() as { count: number },
  abilities: db.prepare('SELECT COUNT(*) as count FROM abilities').get() as { count: number },
  pokemon: db.prepare('SELECT COUNT(*) as count FROM pokemon').get() as { count: number },
  pokemon_abilities: db.prepare('SELECT COUNT(*) as count FROM pokemon_abilities').get() as { count: number },
}

console.log('Seeded database:')
console.log(`  - ${counts.types.count} types`)
console.log(`  - ${counts.locations.count} locations`)
console.log(`  - ${counts.abilities.count} abilities`)
console.log(`  - ${counts.pokemon.count} pokemon`)
console.log(`  - ${counts.pokemon_abilities.count} pokemon abilities`)
