# SPDX-License-Identifier: MIT

# Declares one dependency ref as an advanced cache variable. A cached ref
# outlives later changes to its default, so an existing build tree would keep
# fetching the old dependency version without any indication.
function(havremote_dependency_ref _variable _default _description)
  set("${_variable}" "${_default}" CACHE STRING "${_description}")
  mark_as_advanced("${_variable}")
  if(NOT "${${_variable}}" STREQUAL "${_default}")
    message(WARNING
      "${_variable} is '${${_variable}}' in this build tree, but the project "
      "default is '${_default}'. A CMake cache keeps its ref when the default "
      "changes. Unless this override is intentional, reconfigure with "
      "-D${_variable}=${_default} or with a fresh cache (cmake --fresh).")
  endif()
endfunction()

# Dependency refs can be overridden through the CMake cache
havremote_dependency_ref(HAVREMOTE_WXWIDGETS_REF "v3.3.4" "wxWidgets Git branch or tag")
havremote_dependency_ref(HAVREMOTE_CURL_REF "curl-8_24_0" "curl Git branch or tag")
havremote_dependency_ref(HAVREMOTE_LIBSSH2_REF "libssh2-1.11.1" "libssh2 Git branch or tag")
havremote_dependency_ref(HAVREMOTE_LIBRESSL_REF "v4.4.1" "LibreSSL Git branch or tag")
havremote_dependency_ref(HAVREMOTE_CATCH2_REF "v3.16.1" "Catch2 Git branch or tag")
havremote_dependency_ref(HAVREMOTE_HAVCSON_REF "main" "havCSON Git branch or tag")
