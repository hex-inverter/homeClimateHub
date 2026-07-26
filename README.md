
https://github.com/atc1441/atc_MiThermometer

Build image:
docker build -t homeclimatehub-build .

To start the image with port use:
docker run --rm -it --device=/dev/[YOUR_TTY_PORT] -v "$PWD:/project" homeclimatehub-build

To see all connected devices you can use:
docker run --rm -it --privileged -v "$PWD:/project" homeclimatehub-build
