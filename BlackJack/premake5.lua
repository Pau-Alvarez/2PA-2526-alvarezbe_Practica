
PROJ_DIR = path.getabsolute("./../..")
workspace "BlackJack"
   architecture "x64"
   configurations { "Debug", "Release" }
   startproject "BlackJack"
   location "build"
   libdirs{"."}

project "BlackJack"
kind "ConsoleApp"
   language "C++"
   cppdialect "C++17"
   files
   {
      "source/interfaces/IGames.h",
      "source/interfaces/IPlayer.h",
      "source/interfaces/ITable.h",
      "source/interfaces/Rules.h",

      "source/includes/PABGame.h",
      "source/includes/PABRules.h",
      "source/src/PABGame.cc",
      "source/includes/PABPlayer.h",
      "source/src/PABPlayer.cc",
      "source/includes/PABTable.h",
      "source/src/PABTable.cc",
      "source/src/main.cc",
      "source/premake5.lua",
   }

project "PABPlayer"
   kind "StaticLib"
   language "C++"
   cppdialect "C++17"
   targetdir "lib"
   objdir "build/obj/%{cfg.buildcfg}"
   includedirs { "includes" }
   files {
      "source/includes/PABPlayer.h",
      "source/src/PABPlayer.cc",
      "source/includes/IPlayer.h",
      "source/includes/ITable.h",
      "source/includes/Rules.h"
   }

project "PABTable"
   kind "StaticLib"
   language "C++"
   cppdialect "C++17"
   targetdir "lib"
   objdir "build/obj/%{cfg.buildcfg}"
   includedirs { "includes" }
   files {
      "source/includes/PABTable.h",
      "source/src/PABTable.cc",
      "source/include/ITable.h",
      "source/include/Rules.h"
   }

project "PABGame"
   kind "StaticLib"
   language "C++"
   cppdialect "C++17"
   targetdir "lib"
   objdir "build/obj/%{cfg.buildcfg}"
   includedirs { "includes" }
   files {
      "source/includes/PABGame.h",
      "source/src/PABGame.cc",
      "source/include/IPlayer.h",
      "source/include/ITable.h",
      "source/include/Rules.h",
      "source/include/IGame.h",
   }