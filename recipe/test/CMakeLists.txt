cmake_minimum_required(VERSION 3.16)

project(test LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(ThermoFun REQUIRED)

add_executable(test main.cpp)

target_link_libraries(test ThermoFun::ThermoFun)
