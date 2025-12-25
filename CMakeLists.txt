cmake_minimum_required(VERSION 3.10)

project(MyCalcProject LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

include_directories(inc)

add_library(calc_lib STATIC src/calculator.cpp)

add_executable(my_calculator src/main.cpp)

target_link_libraries(my_calculator PRIVATE calc_lib)
