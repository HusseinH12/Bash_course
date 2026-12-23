#!/bin/bash
sudo tee /etc/yum.repos.d/AppStream.repo <<EOF
[AppStream]
baseurl = file:///mnt/AppStream
enabled = 1
gpgcheck = 0
name = AppStream local repo
EOF

sudo tee /etc/yum.repos.d/BaseOS.repo <<EOF
[BaseOS]
baseurl = file:///mnt/BaseOS
enabled = 1
gpgcheck = 0
name = BaseOS local repo
EOF

sudo tee -a /etc/fstab <<EOF
/dev/sr0    /mnt    iso9660    defaults,ro,nofail    0 0
EOF
systemctl daemon-reload
