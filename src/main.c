#include <stdio.h>
#include <string.h>
#include "lua.h"
#include "lauxlib.h"
#include "lualib.h"

int main(int argc, char **argv) {
    lua_State *L = luaL_newstate();
    luaL_openlibs(L);

    luaL_dostring(L,
        "package.path = package.path .. ';src/?.lua;./?.lua;/data/data/com.termux/files/usr/share/raylua/?.lua'"
    );

    luaL_dostring(L, "rl = require('raylib')");

    if (argc < 2) {
        printf("raylua > type lua, 'exit' to quit\n");
        char line[4096];
        while (1) {
            printf("> ");
            if (!fgets(line, sizeof(line), stdin)) break;
            if (strncmp(line, "exit", 4) == 0) break;
            if (luaL_dostring(L, line) != 0) {
                printf("error: %s\n", lua_tostring(L, -1));
                lua_pop(L, 1);
            }
        }
        lua_close(L);
        return 0;
    }

    if (strcmp(argv[1], "-e") == 0 && argc >= 3) {
        if (luaL_dostring(L, argv[2]) != 0) {
            printf("error: %s\n", lua_tostring(L, -1));
            return 1;
        }
        lua_close(L);
        return 0;
    }

    lua_newtable(L);
    for (int i = 0; i < argc; i++) {
        lua_pushstring(L, argv[i]);
        lua_rawseti(L, -2, i);
    }
    lua_setglobal(L, "arg");

    if (luaL_dofile(L, argv[1]) != 0) {
        printf("error: %s\n", lua_tostring(L, -1));
        return 1;
    }
    lua_close(L);
    return 0;
}
