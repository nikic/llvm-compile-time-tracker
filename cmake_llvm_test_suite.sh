STAGE_DIR=/tmp/llvm-project-build-$2
toolchain=""
target_flag=""
if [ -n "$3" ]; then
    toolchain="--toolchain $PWD/$3.cmake"
    target_flag="--target=$3-linux-gnu"
fi
triple=$($STAGE_DIR/bin/clang $target_flag -print-target-triple)
runtime_dir=$STAGE_DIR/lib/$triple
cmake -GNinja -H./llvm-test-suite -B/tmp/llvm-test-suite-build \
    -C./llvm-test-suite/cmake/caches/$1.cmake \
    -DCMAKE_C_COMPILER=$STAGE_DIR/bin/clang \
    -DCMAKE_EXE_LINKER_FLAGS="-Wl,-rpath,$runtime_dir -Wl,-rpath-link,$runtime_dir" \
    -DTEST_SUITE_USE_PERF=true \
    -DTEST_SUITE_SUBDIRS=CTMark \
    -DTEST_SUITE_RUN_BENCHMARKS=false \
    -DTEST_SUITE_COLLECT_CODE_SIZE=false \
    $toolchain
