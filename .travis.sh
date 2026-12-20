#!/bin/sh

cd ~

git clone --depth=1 -b v1.7.0 https://github.com/libgit2/libgit2.git
cd libgit2/

mkdir build && cd build
cmake .. -DCMAKE_INSTALL_PREFIX=../_install -DBUILD_TESTS=OFF
cmake --build . --target install
