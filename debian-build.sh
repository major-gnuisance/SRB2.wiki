#!/bin/bash

# Exit on error
set -e

# 1. Install build dependencies
hash apt && sudo apt install build-essential git wget p7zip-full nasm libpng-dev zlib1g-dev libsdl2-dev libsdl2-mixer-dev libgme-dev libopenmpt-dev libcurl4-openssl-dev

# 2. Get source code
git clone https://git.magicalgirl.moe/STJr/SRB2.git --branch SRB2_release_2.2.6 --depth 1 SRB2_v2.2.6

# 3. Build executable (assuming x86-64 architecture)
make -C SRB2_v2.2.6/src LINUX64=1 LIBGME_LDFLAGS=-lgme LIBGME_CFLAGS=

# 4. Download the assets, if not already present
# TODO: check integrity and redownload if necessary
if [[ ! -e SRB2-2.2.6-Darwin.dmg ]]; then
    wget https://github.com/STJr/SRB2/releases/download/SRB2_release_2.2.6/SRB2-2.2.6-Darwin.dmg
fi

# 5. Make application directory
mkdir ~/SRB2_app_v2.2.6

# 6. Extract assets
7z e -o"$HOME/SRB2_app_v2.2.6" SRB2-2.2.6-Darwin.dmg 'SRB2-2.2.6-Darwin/Sonic Robo Blast 2.app/Contents/Resources/*.'{pk3,dta,txt}

# 7. Copy srb2 executable
cp SRB2_v2.2.6/bin/Linux64/Release/lsdl2srb2 ~/SRB2_app_v2.2.6/srb2

# 8. Create shell script launcher
cat > ~/SRB2_app_v2.2.6/SRB2.sh <<"EOF"
#!/bin/bash
here="$(dirname "$(readlink -f "$0")")"
export SRB2WADDIR="$here"
exec "$here/srb2" "$@"
EOF

# 9. Create shell script launcher (OpenGL)
cat > ~/SRB2_app_v2.2.6/SRB2_opengl.sh <<"EOF"
#!/bin/bash
here="$(dirname "$(readlink -f "$0")")"
export SRB2WADDIR="$here"
exec "$here/srb2" -opengl "$@"
EOF

# 10. Make launchers executable
chmod +x ~/SRB2_app_v2.2.6/SRB2*.sh

# 11. Run launchers by double clicking them, or:
~/SRB2_app_v2.2.6/SRB2.sh

