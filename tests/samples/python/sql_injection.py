def bad_fstring(cursor, user_id):
    # ruleid: python-sql-injection-raw-format
    cursor.execute(f"SELECT * FROM users WHERE id = {user_id}")


def bad_percent(cursor, user_id):
    # ruleid: python-sql-injection-raw-format
    cursor.execute("SELECT * FROM users WHERE id = %s" % (user_id))


def bad_format(cursor, user_id):
    # ruleid: python-sql-injection-raw-format
    cursor.execute("SELECT * FROM users WHERE id = {}".format(user_id))


def bad_concat(cursor, user_id):
    # ruleid: python-sql-injection-raw-format
    cursor.execute("SELECT * FROM users WHERE id = " + user_id)


def good_parameterized(cursor, user_id):
    # ok: python-sql-injection-raw-format
    cursor.execute("SELECT * FROM users WHERE id = %s", (user_id,))
