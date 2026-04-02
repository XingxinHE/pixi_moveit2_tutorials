#!/bin/bash

# Define the file to patch
FILE="src/moveit_task_constructor/capabilities/src/execute_task_solution_capability.cpp"

if [ -f "$FILE" ]; then
    echo "Patching $FILE..."
    # Check if the include already exists to avoid duplicate entries
    if ! grep -q "#include <fmt/ranges.h>" "$FILE"; then
        sed -i '/#include <fmt\/format.h>/a #include <fmt/ranges.h>' "$FILE"
        echo "Patch applied successfully."
    else
        echo "Patch already applied."
    fi
else
    echo "Error: $FILE not found. Make sure you are in the project root and the repository is cloned."
    exit 1
fi
