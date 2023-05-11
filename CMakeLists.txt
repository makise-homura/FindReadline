cmake_minimum_required(VERSION 3.20)
project(FindReadline_test C)
set(CMAKE_MODULE_PATH "${CMAKE_MODULE_PATH}" "${CMAKE_CURRENT_LIST_DIR}")
add_subdirectory(test)

enable_testing()
add_test(NAME test_readline COMMAND "${CMAKE_COMMAND}" "-DBINARY=$<TARGET_FILE:test_readline>" "-DINPUT=${CMAKE_CURRENT_LIST_DIR}/test/input.bin" "-DFIND=abcdefghi" -P "${CMAKE_CURRENT_LIST_DIR}/test/test.cmake")
