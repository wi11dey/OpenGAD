#!/usr/bin/env tclsh

exec cmake -S bext -B build/bext_build -G Ninja \
    -DCMAKE_BUILD_TYPE=Release \
    "-DCMAKE_INSTALL_PREFIX=[pwd]/build/bext_install" \
    -DUSE_QT=ON \
    {-DTK_CONFIGURE_ARGS:STRING=--enable-aqua;--without-x} \
    -DBEXT_PLIEF_EXECUTABLE:FILEPATH= >@stdout 2>@stderr

exec cmake --build build/bext_build --parallel 1 >@stdout 2>@stderr

exec env DISPLAY= cmake -S brlcad -B build/brlcad -G Ninja \
    -DCMAKE_BUILD_TYPE=Release \
    -DBRLCAD_ENABLE_QT=ON \
    -DBRLCAD_ENABLE_AQUA:BOOL=ON \
    -DBRLCAD_ENABLE_X11:BOOL=OFF \
    -DBRLCAD_ENABLE_STRICT:BOOL=OFF \
    -DOPENSSL_ROOT_DIR:PATH=/opt/homebrew/opt/openssl@3 \
    -DCMAKE_DISABLE_FIND_PACKAGE_OpenCASCADE=ON \
    "-DBRLCAD_EXT_DIR:PATH=[pwd]/build/bext_install" \
    -DP_RPATH_EXECUTABLE:FILEPATH= >@stdout 2>@stderr

exec env DISPLAY= cmake --build build/brlcad --parallel >@stdout 2>@stderr
