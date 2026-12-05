get_filename_component(_cmake_folder "${CMAKE_CURRENT_LIST_DIR}/.." ABSOLUTE)
set(VCPKG_LIBRARY_LINKAGE static)
set(VCPKG_CRT_LINKAGE static)
set(VCPKG_CHAINLOAD_TOOLCHAIN_FILE "${_cmake_folder}/toolchains/armv7-musl.cmake")
