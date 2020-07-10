These steps in a shell script: [debian-build.sh](debian-build.sh)

1. Install build dependencies

`sudo apt install build-essential git wget nasm libpng-dev zlib1g-dev libsdl2-dev libsdl2-mixer-dev libgme-dev libopenmpt-dev libcurl4-openssl-dev`

2. Get source code

`git clone https://git.magicalgirl.moe/STJr/SRB2.git --branch SRB2_release_2.2.4 --depth 1`

3. Build executable (assuming x86-64 architecture)

`make -C SRB2/src LINUX64=1 LIBGME_LDFLAGS=-lgme LIBGME_CFLAGS=`

4. Download the assets

`wget https://launchpad.net/~stjr/+archive/ubuntu/srb2/+sourcefiles/srb2-data/2.2.4-20200512145248/srb2-data_2.2.4-20200512145248.tar.xz -O srb2-data_2.2.4.tar.xz`

5. Make application directory

`mkdir ~/SRB2_app`

6. Extract assets

`tar xf srb2-data_2.2.4.tar.xz -C ~/SRB2_app --strip-components=2 --wildcards assets/installer/*.{pk3,dta,txt}`

7. Copy srb2 executable

`cp SRB2/bin/Linux64/Release/lsdl2srb2 ~/SRB2_app/srb2`

8. Create shell script launcher

```
cat > ~/SRB2_app/SRB2.sh <<"EOF"
#!/bin/bash
here="$(dirname "$(readlink -f "$0")")"
export SRB2WADDIR="$here"
exec "$here/srb2" "$@"
EOF
```

9. Create shell script launcher (OpenGL)

```
cat > ~/SRB2_app/SRB2_opengl.sh <<"EOF"
#!/bin/bash
here="$(dirname "$(readlink -f "$0")")"
export SRB2WADDIR="$here"
exec "$here/srb2" -opengl "$@"
EOF
```

10. Make launchers executable

`chmod +x ~/SRB2_app/SRB2*.sh`

11. Run launchers by double clicking them, or:

`~/SRB2_app/SRB2.sh`


