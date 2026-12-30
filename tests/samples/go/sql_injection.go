package main

import (
	"database/sql"
	"fmt"
)

func badQuery(db *sql.DB, id string) {
	// ruleid: go-sql-injection-concat
	db.Query(fmt.Sprintf("SELECT * FROM users WHERE id = %s", id))
}

func goodQuery(db *sql.DB, id string) {
	// ok: go-sql-injection-concat
	db.Query("SELECT * FROM users WHERE id = $1", id)
}
