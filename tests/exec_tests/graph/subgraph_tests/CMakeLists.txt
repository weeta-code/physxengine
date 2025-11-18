set(
   target
   subgraph_tests
)

set(
   lib_links
   edbdgraph
   test_utils
)

set(
   config_files
)

build_test( ${target} "${target}.cpp" "" "${lib_links}" "${config_files}")
