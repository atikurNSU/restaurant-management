-- Tables for Restaurant Management. server.js runs this file when it starts.
CREATE TABLE IF NOT EXISTS dining_tables (
  id    INTEGER PRIMARY KEY,
  seats INTEGER NOT NULL CHECK (seats > 0)
);
-- dishes picked but not sent to the kitchen yet
CREATE TABLE IF NOT EXISTS draft_items (
  table_id INTEGER NOT NULL REFERENCES dining_tables(id) ON DELETE CASCADE,
  dish     TEXT NOT NULL,
  quantity INTEGER NOT NULL CHECK (quantity > 0),
  PRIMARY KEY (table_id, dish)
);
CREATE TABLE IF NOT EXISTS tickets (
  id       TEXT PRIMARY KEY,
  table_id INTEGER NOT NULL REFERENCES dining_tables(id) ON DELETE CASCADE,
  time     TEXT NOT NULL,
  served   INTEGER NOT NULL CHECK (served IN (0, 1))
);
CREATE TABLE IF NOT EXISTS ticket_items (
  ticket_id TEXT NOT NULL REFERENCES tickets(id) ON DELETE CASCADE,
  dish      TEXT NOT NULL,
  quantity  INTEGER NOT NULL CHECK (quantity > 0),
  PRIMARY KEY (ticket_id, dish)
);
CREATE TABLE IF NOT EXISTS sales (
  id       INTEGER PRIMARY KEY,
  day      TEXT NOT NULL,
  time     TEXT NOT NULL,
  table_id INTEGER NOT NULL,
  total    REAL NOT NULL CHECK (total >= 0),
  paid_by  TEXT NOT NULL CHECK (paid_by IN ('Cash', 'Card', 'Mobile wallet'))
);
CREATE TABLE IF NOT EXISTS sale_items (
  sale_id  INTEGER NOT NULL REFERENCES sales(id) ON DELETE CASCADE,
  dish     TEXT NOT NULL,
  quantity INTEGER NOT NULL CHECK (quantity > 0),
  PRIMARY KEY (sale_id, dish)
);
