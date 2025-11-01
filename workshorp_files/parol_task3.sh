head -c32 /dev/urendom | sha256sum | awk '{print $1}' | cut -c1
