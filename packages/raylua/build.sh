TERMUX_PKG_HOMEPAGE="https://github.com/glowdown-js/raylua-termux"
TERMUX_PKG_DESCRIPTION="Lua + raylib + C, one pkg for Termux"
TERMUX_PKG_LICENSE="MIT"
TERMUX_PKG_MAINTAINER="GlowdownJs"
TERMUX_PKG_VERSION="1.0.0"
TERMUX_PKG_SRCURL="https://github.com/glowdown-js/raylua-termux/archive/refs/tags/v1.0.0.tar.gz"
TERMUX_PKG_SHA256="SKIP"
TERMUX_PKG_AUTO_UPDATE=false
TERMUX_PKG_DEPENDS="clang, luajit, lua, bash, coreutils, grep, sed, make, git"
TERMUX_PKG_BUILD_IN_SRC=true

termux_step_make() {
  if [ ! -d raylib ]; then
    git clone --depth 1 https://github.com/raysan5/raylib raylib
  fi
  if [ ! -d luajit ]; then
    git clone --depth 1 https://github.com/LuaJIT/LuaJIT luajit
  fi

  cd luajit/src
  make -j$(nproc) HOST_CC="gcc" TARGET_SYS=Linux TARGET_ARCH=arm64
  cd ../..

  luajit/src/luajit tools/genbind.lua src/raylib.lua

  cd raylib/src
  make -j$(nproc) PLATFORM=PLATFORM_DESKTOP \
    GRAPHICS=GRAPHICS_API_OPENGL_ES2 \
    RAYLIB_LIBTYPE=SHARED \
    CC=$CC
  cd ../..

  $CC -O2 -o raylua \
    src/main.c \
    -Iluajit/src \
    luajit/src/libluajit.a \
    -lm -ldl
}

termux_step_make_install() {
  install -Dm755 raylua $TERMUX_PREFIX/bin/raylua
  install -Dm644 src/raylib.lua $TERMUX_PREFIX/share/raylua/raylib.lua
  install -Dm755 raylib/src/libraylib.so $TERMUX_PREFIX/lib/libraylib.so
  install -Dm644 raylib/src/raylib.h $TERMUX_PREFIX/include/raylib.h
  install -Dm644 raylib/src/raymath.h $TERMUX_PREFIX/include/raymath.h
  install -Dm644 raylib/src/rlgl.h $TERMUX_PREFIX/include/rlgl.h
  install -Dm644 raylib/src/rcamera.h $TERMUX_PREFIX/include/rcamera.h
}
