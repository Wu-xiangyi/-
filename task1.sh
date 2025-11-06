
sudo apt update
sudo apt install -y git g++ cmake

cd ~
git clone https://github.com/gabime/spdlog.git
cd spdlog

mkdir build && cd build
cmake ..
make -j4
sudo make install
