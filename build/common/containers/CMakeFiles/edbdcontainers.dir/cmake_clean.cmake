file(REMOVE_RECURSE
  "../../bin/libedbdcontainers.dylib"
  "../../bin/libedbdcontainers.pdb"
)

# Per-language clean rules from dependency scanning.
foreach(lang )
  include(CMakeFiles/edbdcontainers.dir/cmake_clean_${lang}.cmake OPTIONAL)
endforeach()
