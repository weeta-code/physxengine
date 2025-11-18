set(
   target
   rk4_midpoint_calculator_tests
)

set(
   lib_links
   physics
)

set(
   config_files
)

build_test( ${target} "${target}.cpp" "" "${lib_links}" "${config_files}")
