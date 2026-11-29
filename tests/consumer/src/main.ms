import (
	environment from "@std/os/env.ms",

	Config, open from "@pg/conn.ms",
	Value from "@pg/value.ms",
)

// Runs one query through the package, fetched as a git dependency.
fn main() Void! {
	env := environment()?
	port := ok_or(env.get_or("PGPORT", "5432").parse_int(), Error("bad PGPORT"))?
	var conn = open(Config(port: port, password: env.get_or("PGPASSWORD", "").clone()))?
	rows := conn.query("select $1::int8 + 1", [Value.Int(41)])?
	print(f"{rows.rows[0][0]}")
	conn.close()?
	return ok()
}
