source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
function fish_greeting
#    # smth smth
end
function fan
    switch $argv[1]
        case fast
            echo level full-speed | sudo tee /proc/acpi/ibm/fan > /dev/null
            echo "Fans set to maximum speed."

        case auto
            echo level auto | sudo tee /proc/acpi/ibm/fan > /dev/null
            echo "Fans set to automatic."

        case '*'
            echo "Usage: fan {fast|auto}"
            return 1
    end
end
