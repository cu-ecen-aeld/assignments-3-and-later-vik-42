#!/bin/sh
# Finder app
# First argument is a path to a directory (filesdir)
# Second argument is a string which will be searched within these files (searchstr)

filesdir="$1"
searchstr="$2"

# Extract the directory path from the full file path
dirpath=$(dirname "$writefile")

# Create the directory if it doesn't exist. Exit 1 if this fails.
if ! mkdir -p "$dirpath"; then
    echo "Error: Could not create directory $dirpath"
    exit 1
fi

# 1. Check if both parameters are specified
if [ -z "$filesdir" ] || [ -z "$searchstr" ]; then
    echo "Error: Both filesdir and searchstr must be specified."
    exit 1
fi

# 2. Check if filesdir is actually a directory
if [ ! -d "$filesdir" ]; then
    echo "Error: '$filesdir' is not a directory."
    exit 1
fi

# 3. Count the total number of files in the directory (and subdirectories)
num_files=$(find "$filesdir" -type f | wc -l)

# 4. Count the number of matching lines across all those files
num_lines=$(grep -r "$searchstr" "$filesdir" 2>/dev/null | wc -l)

# 5. Print the result
echo "The number of files are $num_files and the number of matching lines are $num_lines"
exit 0