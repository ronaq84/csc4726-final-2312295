
#!/bin/bash

# Check whether N is provided
if [ -z "$1" ]; then
    echo "Usage: sudo ./setup.sh N"
    exit 1
fi

N="$1"

# Define group names
SALES_GROUP="sales$N"
HR_GROUP="hr$N"

# Define usernames
SALES_USER1="ali$N"
SALES_USER2="sara$N"
HR_USER1="omar$N"
HR_USER2="zara$N"

# Create groups if they do not exist
getent group "$SALES_GROUP" >/dev/null || groupadd "$SALES_GROUP"
getent group "$HR_GROUP" >/dev/null || groupadd "$HR_GROUP"

# Create users if they do not exist
if ! id "$SALES_USER1" >/dev/null 2>&1; then
    useradd -m -g "$SALES_GROUP" "$SALES_USER1"
fi

if ! id "$SALES_USER2" >/dev/null 2>&1; then
    useradd -m -g "$SALES_GROUP" "$SALES_USER2"
fi

if ! id "$HR_USER1" >/dev/null 2>&1; then
    useradd -m -g "$HR_GROUP" "$HR_USER1"
fi

if ! id "$HR_USER2" >/dev/null 2>&1; then
    useradd -m -g "$HR_GROUP" "$HR_USER2"
fi

# create department folders
mkdir -p "/srv/$SALES_GROUP"
mkdir -p "/srv/$HR_GROUP"

# set ownership and permissions
chown root:"$SALES_GROUP" "/srv/$SALES_GROUP"
chmod 2770 "/srv/$SALES_GROUP"

chown root:"$HR_GROUP" "/srv/$HR_GROUP"
chmod 2770 "/srv/$HR_GROUP"

# xreate protected backup folder
mkdir -p /srv/backups
chown root:root /srv/backups
chmod 700 /srv/backups

echo "our mini office server setup completed successfully."

