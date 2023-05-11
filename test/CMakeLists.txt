find_package(Readline REQUIRED)

message("Readline_FOUND:        ${Readline_FOUND}")
message("Readline_INCLUDE_DIRS: ${Readline_INCLUDE_DIRS}")
message("Readline_VERSION:      ${Readline_VERSION}")
message("Readline_LIBRARIES:    ${Readline_LIBRARIES}")
message("Readline_LIBRARY_DIRS: ${Readline_LIBRARY_DIRS}")

add_executable(test_readline test.c)
target_include_directories(test_readline PRIVATE ${Readline_INCLUDE_DIRS})
target_link_directories(test_readline PRIVATE ${Readline_LIBRARY_DIRS})
target_link_libraries(test_readline ${Readline_LIBRARIES})
