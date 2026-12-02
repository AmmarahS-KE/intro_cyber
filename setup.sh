#!/bin/bash

# Define the three usernames: apple (User 1), banana (User 2), and cherry (User 3)
USERS=("apple" "banana" "cherry")

echo "Starting user and directory setup for apple, banana, and cherry..."

# Loop through each user to create accounts, home directories, and subdirectories
for USER in "${USERS[@]}"; do
    # Check if the user's home directory already exists and delete its contents if it does
    if [ -d "/home/$USER" ]; then
        echo "Home directory for $USER already exists. Deleting everything inside..."
        rm -rf "/home/$USER"/* "/home/$USER"/.[!.]* 2>/dev/null
    fi

    # Create the user with a home directory if the account does not exist yet
    if ! id "$USER" &>/dev/null; then
        echo "Creating user $USER with a home directory..."
        useradd -m "$USER"
    else
        echo "User $USER already exists. Ensuring home directory exists..."
        mkdir -p "/home/$USER"
    fi

    # Create 'homework' and 'projects' directories inside the user's home directory
    echo "Creating 'homework' and 'projects' directories for $USER..."
    mkdir -p "/home/$USER/homework" "/home/$USER/projects"

    # Set proper ownership so each user owns their home directory and folders
    chown -R "$USER:$USER" "/home/$USER"
done

# Create 'homework1' in User 1's (apple) homework directory with the required text
echo "Creating homework1 in apple's homework directory..."
echo "My Answers" > /home/apple/homework/homework1
chown apple:apple /home/apple/homework/homework1

# Create a hard link in User 2's (banana) homework directory pointing to apple's homework1
echo "Creating hard link in banana's homework directory..."
ln /home/apple/homework/homework1 /home/banana/homework/homework1

# Create a symbolic (soft) link in User 3's (cherry) homework directory pointing to apple's homework1
echo "Creating symbolic link in cherry's homework directory..."
ln -s /home/apple/homework/homework1 /home/cherry/homework/homework1

# Print the contents of 'homework1' to the terminal for each user
echo "Printing contents of homework1 for each user:"
for USER in "${USERS[@]}"; do
    echo "--- Contents for $USER ---"
    cat "/home/$USER/homework/homework1"
done


