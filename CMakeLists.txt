
cmake_minimum_required(VERSION 3.13)

project(sloppy)

option(SLOPPY_PROTO_SHARED "Use a shared library for protos. Speeds up linking but doesn't work on some systems." OFF)

if(NOT CMAKE_BUILD_TYPE)
	set(CMAKE_BUILD_TYPE "Debug")
endif()

find_package(Protobuf REQUIRED)
find_package(absl CONFIG QUIET)
find_package(Lua 5.4 EXACT REQUIRED)
find_package(Threads REQUIRED)

add_subdirectory("extern/enet-1.3.17")
add_subdirectory("extern/replxx-0.0.4")
add_subdirectory("extern/inih-r56")

set(CMAKE_CXX_STANDARD "17")

if(SLOPPY_PROTO_SHARED)
	add_library(sloppy_proto SHARED)
else()
	add_library(sloppy_proto STATIC)
endif()
file(MAKE_DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}/proto/proto")
file(GLOB proto_srcs "${CMAKE_CURRENT_SOURCE_DIR}/proto/*.proto")
target_include_directories(sloppy_proto PUBLIC "${CMAKE_CURRENT_BINARY_DIR}/proto")
target_include_directories(sloppy_proto PUBLIC "${Protobuf_INCLUDE_DIRS}")
target_sources(sloppy_proto PRIVATE ${proto_srcs})
protobuf_generate(
    TARGET sloppy_proto
    LANGUAGE cpp
    APPEND_PATH
    PROTOC_OUT_DIR "${CMAKE_CURRENT_BINARY_DIR}/proto/proto"
)
target_link_libraries(sloppy_proto PUBLIC protobuf::libprotobuf)

add_executable(sloppy_cmdids_processor "tool/cmdids_processor.cpp")
set(cmdids_processor "$<TARGET_FILE:sloppy_cmdids_processor>")
set(cmdids_dependency sloppy_cmdids_processor)
if(CMAKE_CROSSCOMPILING)
    find_program(SLOPPY_HOST_CXX NAMES c++ g++ REQUIRED NO_CMAKE_FIND_ROOT_PATH)
    set(cmdids_processor "${CMAKE_CURRENT_BINARY_DIR}/sloppy_cmdids_processor_host")
    add_custom_command(OUTPUT "${cmdids_processor}"
        COMMAND "${SLOPPY_HOST_CXX}" -std=c++17 "${CMAKE_CURRENT_SOURCE_DIR}/tool/cmdids_processor.cpp" -o "${cmdids_processor}"
        DEPENDS "${CMAKE_CURRENT_SOURCE_DIR}/tool/cmdids_processor.cpp" VERBATIM)
    set(cmdids_dependency "${cmdids_processor}")
endif()
add_custom_command(
	OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/proto/proto/cmdids.cpp" "${CMAKE_CURRENT_BINARY_DIR}/proto/proto/cmdids.hpp"
	DEPENDS ${cmdids_dependency} "${CMAKE_CURRENT_SOURCE_DIR}/proto/cmdids.csv"
	COMMAND "${cmdids_processor}" "${CMAKE_CURRENT_SOURCE_DIR}/proto/cmdids.csv" "${CMAKE_CURRENT_BINARY_DIR}/proto/proto/cmdids.cpp" "${CMAKE_CURRENT_BINARY_DIR}/proto/proto/cmdids.hpp"
	VERBATIM
)
target_sources(sloppy_proto PRIVATE "${CMAKE_CURRENT_BINARY_DIR}/proto/proto/cmdids.cpp")

add_executable(sloppy_binpack "tool/binpack.cpp")
set(binpack_processor "$<TARGET_FILE:sloppy_binpack>")
set(binpack_dependency sloppy_binpack)
if(CMAKE_CROSSCOMPILING)
    set(binpack_processor "${CMAKE_CURRENT_BINARY_DIR}/sloppy_binpack_host")
    add_custom_command(OUTPUT "${binpack_processor}"
        COMMAND "${SLOPPY_HOST_CXX}" -std=c++17 "${CMAKE_CURRENT_SOURCE_DIR}/tool/binpack.cpp" -o "${binpack_processor}"
        DEPENDS "${CMAKE_CURRENT_SOURCE_DIR}/tool/binpack.cpp" VERBATIM)
    set(binpack_dependency "${binpack_processor}")
endif()
set(sloppy_binpack_files
	"static/sloppy_cat.png"
)
list(TRANSFORM sloppy_binpack_files PREPEND "${CMAKE_CURRENT_SOURCE_DIR}/")
add_custom_command(
	OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/binpack_output.cpp"
	DEPENDS ${binpack_dependency} "${sloppy_binpack_files}"
	COMMAND "${binpack_processor}" "${CMAKE_CURRENT_BINARY_DIR}/binpack_output.cpp" "${CMAKE_CURRENT_SOURCE_DIR}/static" ${sloppy_binpack_files}
	VERBATIM
)
add_library(sloppy_binpack_output "${CMAKE_CURRENT_BINARY_DIR}/binpack_output.cpp")

add_executable(sloppy
	"src/soggy.cpp"
	"src/packet.cpp"
	"src/game_data.cpp"
	"src/log.cpp"
	"src/dispatch.cpp"
	"src/configfile.cpp"
)
target_include_directories(sloppy PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/include")
target_include_directories(sloppy PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/extern")
target_include_directories(sloppy PRIVATE "${LUA_INCLUDE_DIR}")
target_include_directories(sloppy PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/extern/enet-1.3.17/include")
target_include_directories(sloppy PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/extern/rapidjson-1.1.0/include")
target_include_directories(sloppy PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/extern/cpp-httplib-0.11.3")
if(WIN32)
    target_link_libraries(sloppy PRIVATE winmm ws2_32)
    target_compile_definitions(sloppy PRIVATE WIN32_LEAN_AND_MEAN NOMINMAX _CRT_SECURE_NO_WARNINGS)
    if(MSVC)
        target_compile_options(sloppy PRIVATE /utf-8 /EHsc)
    endif()
endif()
target_link_libraries(sloppy PRIVATE sloppy_proto)
if(absl_FOUND)
    target_link_libraries(sloppy PRIVATE absl::status absl::strings absl::base)
endif()
target_link_libraries(sloppy PRIVATE sloppy_binpack_output)
target_link_libraries(sloppy PRIVATE inih)
target_link_libraries(sloppy PRIVATE enet)
target_link_libraries(sloppy PRIVATE replxx)
target_link_libraries(sloppy PRIVATE ${LUA_LIBRARIES})
target_link_libraries(sloppy PRIVATE Threads::Threads)
target_compile_definitions(sloppy PRIVATE RAPIDJSON_HAS_STDSTRING=1 RAPIDJSON_NOMEMBERITERATORCLASS=1)
if(UNIX)
    set_property(TARGET sloppy APPEND PROPERTY BUILD_RPATH "$ORIGIN")
endif()

option(SLOPPY_MINGW_STATIC_RUNTIME "Statically link MinGW runtime (reduces DLL requirements)" ON)
if(MINGW AND SLOPPY_MINGW_STATIC_RUNTIME)
    foreach(sloppy_exe sloppy sloppy_cmdids_processor sloppy_binpack)
        target_link_options(${sloppy_exe} PRIVATE -static -static-libgcc -static-libstdc++)
    endforeach()
endif()
