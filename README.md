# Pokemon Query Interview Project

Build an API that converts natural language questions about Pokemon into SQL queries using an LLM.

## Setup

### 1. Backend

```bash
cd backend
npm install
npm run seed  # Creates SQLite database and seeds Pokemon data
npm run dev
```

Server runs on http://localhost:4000

### 2. Frontend

```bash
cd frontend
npm install
npm run dev
```

App runs on http://localhost:5173

## Database Schema

```
types (id, name)
locations (id, name, region)
abilities (id, name, description)
pokemon (id, name, type1_id, type2_id, location_id, hp, attack, defense, speed, generation)
pokemon_abilities (pokemon_id, ability_id, is_hidden)
```

### Relationships

- `pokemon.type1_id` → `types.id` (required)
- `pokemon.type2_id` → `types.id` (nullable, for dual-type Pokemon)
- `pokemon.location_id` → `locations.id`
- `pokemon_abilities` is a many-to-many junction table

### Sample Data

- 18 types (Fire, Water, Grass, etc.)
- 20 locations across Kanto, Johto, and Hoenn
- 25 abilities
- 200 Pokemon (Gen 1-3)

## Your Task

Complete this project in 3 parts:

---

### Part 1: Database Setup

The SQLite database is already set up for you.

**Goals:**
- Run `npm run seed` to create and populate the database
- Create a `POST /api/sql` endpoint that accepts raw SQL and returns results
- Verify you can query the Pokemon data

**Example:**

Request:
```json
{ "sql": "SELECT name FROM pokemon WHERE generation = 1 LIMIT 5" }
```

Response:
```json
{
  "results": [
    { "name": "Bulbasaur" },
    { "name": "Charmander" },
    { "name": "Squirtle" },
    { "name": "Pikachu" },
    { "name": "Jigglypuff" }
  ]
}
```

---

### Part 2: Natural Language to SQL

Create a route that converts natural language questions into SQL queries using an LLM.

**Goals:**
- Create a `POST /api/nl-to-sql` endpoint
- Accept a natural language question about Pokemon
- Use an LLM (e.g., OpenAI, Anthropic) to generate the corresponding SQL query
- Return the generated SQL (do NOT execute it yet)

**Example:**

Request:
```json
{ "query": "What fire type Pokemon are found in Kanto?" }
```

Response:
```json
{
  "sql": "SELECT p.name FROM pokemon p JOIN types t ON p.type1_id = t.id JOIN locations l ON p.location_id = l.id WHERE t.name = 'Fire' AND l.region = 'Kanto'"
}
```

---

### Part 3: Full Integration

Combine Parts 1 and 2 into a complete natural language query system.

**Goals:**
- Create a `POST /api/query` endpoint
- Accept a natural language question
- Use the LLM to convert it to SQL (Part 2)
- Execute the SQL against the database (Part 1)
- Return both the SQL and the results to the frontend

**Example:**

Request:
```json
{ "query": "What fire type Pokemon are found in Kanto?" }
```

Response:
```json
{
  "sql": "SELECT p.name FROM pokemon p JOIN types t ON p.type1_id = t.id JOIN locations l ON p.location_id = l.id WHERE t.name = 'Fire' AND l.region = 'Kanto'",
  "results": [
    { "name": "Charmander" },
    { "name": "Vulpix" },
    { "name": "Growlithe" },
    { "name": "Ponyta" }
  ]
}
```

---

## Bonus Extensions

If you finish early, pick one of these:

### Bonus A: Query History

Add query history functionality:

**Goals:**
- Store the last 10 queries (in-memory is fine)
- Create a `GET /api/history` endpoint that returns past queries
- Include the natural language question, generated SQL, and timestamp

**Example:**

Request:
```
GET /api/history
```

Response:
```json
{
  "history": [
    {
      "query": "What fire type Pokemon are found in Kanto?",
      "sql": "SELECT p.name FROM pokemon p JOIN types t ON ...",
      "timestamp": "2025-01-15T10:30:00Z"
    },
    {
      "query": "Show me all water Pokemon with high speed",
      "sql": "SELECT p.name FROM pokemon p JOIN types t ON ...",
      "timestamp": "2025-01-15T10:28:00Z"
    }
  ]
}
```

---

### Bonus B: Natural Language Mutations

Extend the LLM to handle data modifications, not just queries.

**Goals:**
- Support INSERT/UPDATE/DELETE via natural language
- LLM determines the operation type and generates appropriate SQL

**Examples:**

```json
POST /api/query
{ "query": "Add a new fire/flying Pokemon called Blazewing in Pallet Town with 80 HP, 95 attack, 70 defense, and 110 speed" }

Response:
{
  "sql": "INSERT INTO pokemon (name, type1_id, type2_id, ...) VALUES (...)",
  "results": { "id": 201, "name": "Blazewing" }
}
```

```json
POST /api/query
{ "query": "Update Pikachu's speed to 120" }

Response:
{
  "sql": "UPDATE pokemon SET speed = 120 WHERE name = 'Pikachu'",
  "results": { "rowsAffected": 1 }
}
```

```json
POST /api/query
{ "query": "Remove Magikarp from the database" }

Response:
{
  "sql": "DELETE FROM pokemon WHERE name = 'Magikarp'",
  "results": { "rowsAffected": 1 }
}
```

---

### Bonus C: Clarifying Questions

When the LLM doesn't have enough information to generate a valid query, it should ask for clarification instead of guessing.

**Goals:**
- Detect ambiguous or incomplete requests
- Return a follow-up question instead of SQL
- Works for both queries and mutations

**Examples:**

```json
POST /api/query
{ "query": "Show me the strong Pokemon" }

Response:
{
  "needsMoreInfo": true,
  "question": "What do you mean by 'strong'? High attack, high defense, high HP, or high overall stats?"
}
```

```json
POST /api/query
{ "query": "I discovered a new Pokemon called Sparkfin" }

Response:
{
  "needsMoreInfo": true,
  "question": "What type is Sparkfin? And what are its stats (HP, attack, defense, speed)?"
}
```
