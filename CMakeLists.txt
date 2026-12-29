
cmake_minimum_required(VERSION 3.16)

project(SystemMonitor
    VERSION 1.0
    LANGUAGES CXX
)

# C++ standard
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# Enable compiler warnings
add_compile_options(
    -Wall
    -Wextra
    -Wpedantic
)

# Source files
add_executable(system_monitor
    src/main.cpp
)

# Output executable inside build directory
set_target_properties(system_monitor PROPERTIES
    RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}"
)

