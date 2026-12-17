cmake_minimum_required(VERSION 3.12)

find_package(Git REQUIRED)
set(patch "${CMAKE_CURRENT_LIST_DIR}/yarp-3.12.3-opencv5.patch")

execute_process(
  COMMAND "${GIT_EXECUTABLE}" apply --ignore-space-change --reverse --check "${patch}"
  WORKING_DIRECTORY "${YARP_SOURCE_DIR}"
  RESULT_VARIABLE already_applied
  OUTPUT_QUIET ERROR_QUIET)
if(already_applied EQUAL 0)
  return()
endif()

execute_process(
  COMMAND "${GIT_EXECUTABLE}" apply --ignore-space-change "${patch}"
  WORKING_DIRECTORY "${YARP_SOURCE_DIR}"
  RESULT_VARIABLE patch_result)
if(NOT patch_result EQUAL 0)
  message(FATAL_ERROR "Could not apply the OpenCV 5 backport to YARP 3.12.3")
endif()
