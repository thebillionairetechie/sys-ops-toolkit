#!/bin/bash
set -euo pipefail
mkdir -p ../logs
LOG_FILE="../logs/file_manager.log"

# Guardrail: Check arguments FIRST before printing anything
# If there are no arguments at all, OR if it's not "list" and has less than 2 arguments
if [ $# -lt 1 ] || { [ "$1" != "list" ] && [ $# -lt 2 ]; }; then
        echo "Error: Missing arguments."
        echo "Usage: $0 <action> <filename> [new_filename]"
        echo "Possible actions: create, delete, list, rename"
        exit 1
fi

case "$1" in
        create)
                if [ -f "$2" ]; then
                        echo "File already exists. Enter another filename."
                        exit 1
                else
                        touch "$2"
                        echo "$(date): CREATED file '$2'" | tee -a "$LOG_FILE"
                fi
        ;;

        delete)
                if [ ! -f "$2" ]; then
                        echo "File does not exist. Enter another filename."
                        exit 1
                else
                        rm "$2"
                        echo "$(date): DELETED file '$2'" | tee -a "$LOG_FILE"
                fi
        ;;

        list)
                echo "--- Directory Listing ---" | tee -a "$LOG_FILE"
                ls -la | tee -a "$LOG_FILE"
        ;;

        rename)
                # Guardrail: Rename requires a third parameter (New Name)
                if [ -z "${3:-}" ]; then
                        echo "Error: Rename requires a new filename target."
                        exit 1
                fi
                mv "$2" "$3"
                echo "$(date): RENAMED '$2' to '$3'" | tee -a "$LOG_FILE"
                ;;

        *)
                echo "Invalid command. Ensure all commands are written in lowercase."
                exit 1
        ;;
esac
