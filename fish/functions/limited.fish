function limited
    if test (count $argv) -lt 2
        echo "Usage: limited <speed> <pacman-args>"
        echo "Example: limited 2M -Syu"
        return 1
    end
    
    set -l rate $argv[1]
    set -l pacman_args $argv[2..-1]
    set -l tmp_conf (mktemp /tmp/pacman-limit.XXXXXX.conf)
    
    # Copy current config and inject XferCommand under [options]
    sed "/^\[options\]/a XferCommand = /usr/bin/curl --limit-rate $rate -L -C - -f -o %o %u" /etc/pacman.conf > $tmp_conf
    
    # Run pacman with the temporary config
    sudo pacman --config $tmp_conf $pacman_args
    set -l exit_status $status
    
    # Clean up the temporary file
    rm -f $tmp_conf
    return $exit_status
    
end
