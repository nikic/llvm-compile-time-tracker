STAGE1_DIR=/tmp/llvm-project-build-stage1
BUILD_DIR=/tmp/llvm-project-build-stage2
TRIPLE=$($STAGE1_DIR/bin/clang -print-target-triple)
STAGE1_LIB_DIR=$STAGE1_DIR/lib/$TRIPLE
# Keep stage2 binaries on stage1's runtime DSOs during configure/build so they
# don't switch mid-build while stage2's own runtimes are being written; afterward
# RUNPATH resolves them to stage2's bootstrapped DSOs. Put stage1/bin on PATH so
# the stage2 runtimes build finds ld.lld (LLVM_USE_LINKER is forwarded) and
# binutils without building them in stage2.
rm -rf $BUILD_DIR && \
LD_LIBRARY_PATH="$STAGE1_LIB_DIR${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}" \
    ./cmake_llvm_project_stage2.sh && \
./timeit.sh --summary $BUILD_DIR/build.time \
    env PATH="$STAGE1_DIR/bin:$PATH" \
    LD_LIBRARY_PATH="$STAGE1_LIB_DIR${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}" \
    ninja -j`nproc` -C$BUILD_DIR clang runtimes
