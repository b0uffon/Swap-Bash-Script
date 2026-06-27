#!/bin/bash

# bash script for creating a swap file

# ============ Variable definitions =================

SWAP_SIZE_GB=2 # defines the swap size as 2 GB

REQUIRED_SIZE_KB=$((SWAP_SIZE_GB * 1024 * 1024)) # converts the size to KB, since df works better with kilobytes

FREE_SPACE_KB=$(df -k / | awk 'NR==2 {print $4}')

# ===================================================

echo -e "\n\n"

echo -e "======== Checking system resources ==========\n"

free -h

echo -e "\n\n=============================================\n\n"

# compares the available disk space with the required swap size.
# if there is not enough space, an error is displayed and the script exits
# to prevent the system from running out of disk space.
if [ "$FREE_SPACE_KB" -lt "$REQUIRED_SIZE_KB" ]; then

    echo -e "ERROR: NOT ENOUGH DISK SPACE\n\n"

    echo "Required: ${SWAP_SIZE_GB} GB\n\n"

    exit 1

# if there is enough space, ask the user whether they want to create the swap file.
# if the user types 'n' or 'N', the script exits.
else

    echo -e "\nEverything looks good so far.\n"

    echo -e "\nDo you want to continue and create the swap file?\n"

    read -p "Yes (s) No (n): " option

    if [[ "$option" = "n" || "$option" = "N" ]]; then

        echo -e "\nExiting the program.\n"

        exit 1

    # any answer other than 'n' or 'N' continues the process.
    # the following commands require sudo privileges.
    # the sleep commands simply add a short delay between each step.
    else
        echo -e "\n[+] Starting swap creation...\n"
        sleep 2

        echo -e "\n[+] Creating swap file...\n"
        sudo fallocate -l 2G /swapfile_2g
        # allocates an empty 2 GB file named /swapfile_2g
        sleep 2

        echo -e "\n[+] Setting file permissions...\n"
        sudo chmod 600 /swapfile_2g
        # restricts access so only the root user can read and write the file
        sleep 2

        echo -e "\n[+] Formatting the file as swap...\n"
        sudo mkswap /swapfile_2g
        # initializes the file as swap space
        sleep 2

        echo -e "\n[+] Enabling swap...\n"
        sudo swapon /swapfile_2g
        # instructs the operating system to use the file as swap memory
        sleep 2

        echo -e "\n[+] Swap is now active!\n"
        echo -e "\n"
        ls -la /swapfile_2g
        echo -e "\n"

        exit 0
    fi
fi
