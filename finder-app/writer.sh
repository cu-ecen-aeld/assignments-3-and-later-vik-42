#!/bin/sh
# Writer app
# First attribute: Full path to a file, including filename (writefile)
# Second attribute: String to be written in that file (writestr)

writefile=$1
writestr=$2

# Exit 1 if some of the arguments above were not specified
if [ -z "$writefile" ] || [ -z "$writestr" ]; then
    echo "Error: Both file path and text string must be specified."
    exit 1
fi

# Extract the directory path from the full file path
dirpath=$(dirname "$writefile")

# Create the directory if it doesn't exist. Exit 1 if this fails.
if ! mkdir -p "$dirpath"; then
    echo "Error: Could not create directory $dirpath"
    exit 1
fi

# Determine if file exists for the final console message
if [ -f "$writefile" ]; then
    status_msg="File existed, it has been overwritten."
else
    status_msg="File did not exist, we created it."
fi

# Try to write the file, exit 1 if it fails
if echo "$writestr" > "$writefile"; then
    echo "$status_msg"
    exit 0
else
    echo "Error: The file could not be created or written to."
    exit 1
fi