cmake_minimum_required(VERSION 3.20)
project(HelloCpp LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

find_package(fmt CONFIG REQUIRED)

add_executable(hello src/main.cpp)

target_link_libraries(hello PRIVATE fmt::fmt)