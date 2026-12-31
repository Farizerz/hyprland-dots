mkdir -p /run/media/fariz/OS
mount -t ntfs-3g -o rw,uid=1000,gid=1000,umask=022,exec /dev/nvme0n1p3 /run/media/fariz/OS
mkdir -p /run/media/fariz/Data
mount -t ntfs-3g -o rw,uid=1000,gid=1000,umask=022,exec /dev/nvme0n1p5 /run/media/fariz/Data
