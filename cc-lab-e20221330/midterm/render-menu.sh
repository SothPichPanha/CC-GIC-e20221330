#!/bin/bash

DB="canteen"
OUTPUT="/var/www/html/menu.html"

DB_TIME=$(mysql --defaults-extra-file=/etc/canteen/db.cnf "$DB" -N -B -e "SELECT NOW();")

MENU=$(mysql --defaults-extra-file=/etc/canteen/db.cnf "$DB" -N -B -e "SELECT item_name, price_usd, added_by FROM menu_items ORDER BY id;")

cat > "$OUTPUT" <<EOF
<!DOCTYPE html>
<html>
<head>
<title>Canteen Menu</title>
</head>
<body>
<h1>Canteen Menu</h1>
<h3>Student Name: Soth Pichpanha</h3>
<h3>Student ID: e20221330</h3>
<table border="1" cellpadding="10">
<tr><th>Dish Name</th><th>Price (USD)</th><th>Added By</th></tr>
EOF

while IFS=$'\t' read -r name price added; do
    echo "<tr><td>$name</td><td>$price</td><td>$added</td></tr>" >> "$OUTPUT"
done <<< "$MENU"

cat >> "$OUTPUT" <<EOF
</table>
<h3>Database Time: $DB_TIME</h3>
</body>
</html>
EOF

chmod 644 "$OUTPUT"

echo "Menu page generated successfully!"