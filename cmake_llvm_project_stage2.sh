STAGE1_DIR=/tmp/llvm-project-build-stage1
TRIPLE=$($STAGE1_DIR/bin/clang -print-target-triple)
STAGE1_LIB_DIR=$STAGE1_DIR/lib/$TRIPLE

# Disable unused tools that the runtimes ExternalProject would otherwise pull in
# via TOOLCHAIN_TOOLS and ThinLTO-link in stage2.
cmake -GNinja -H./llvm-project/llvm -B/tmp/llvm-project-build-stage2 \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_C_COMPILER=$STAGE1_DIR/bin/clang \
    -DCMAKE_CXX_COMPILER=$STAGE1_DIR/bin/clang++ \
    -DCMAKE_C_COMPILER_LAUNCHER=$PWD/timeit_launcher.sh \
    -DCMAKE_CXX_COMPILER_LAUNCHER=$PWD/timeit_launcher.sh \
    -DCMAKE_C_LINKER_LAUNCHER=$PWD/timeit_launcher.sh \
    -DCMAKE_CXX_LINKER_LAUNCHER=$PWD/timeit_launcher.sh \
    -DCMAKE_BUILD_RPATH="\$ORIGIN/../lib;\$ORIGIN/../lib/$TRIPLE;$STAGE1_LIB_DIR" \
    -DLLVM_ENABLE_PROJECTS="clang" \
    -DLLVM_ENABLE_RUNTIMES="libcxx;libcxxabi;libunwind" \
    -DLLVM_BUILTIN_TARGETS="default" \
    -DLLVM_TARGETS_TO_BUILD="X86" \
    -DLLVM_BUILD_TOOLS=false \
    -DLLVM_INCLUDE_TESTS=false \
    -DLLVM_INCLUDE_BENCHMARKS=false \
    -DLLVM_APPEND_VC_REV=false \
    -DLLVM_USE_LINKER=lld \
    -DLLVM_ENABLE_LTO=Thin \
    -DLLVM_ENABLE_LIBCXX=true \
    -DCLANG_DEFAULT_CXX_STDLIB=libc++ \
    -DCLANG_DEFAULT_RTLIB=compiler-rt \
    -DCLANG_DEFAULT_UNWINDLIB=libunwind \
    -DCLANG_ENABLE_ARCMT=false \
    -DCLANG_ENABLE_STATIC_ANALYZER=false \
    -DCLANG_ENABLE_CIR=false \
    -DCLANG_TOOL_CLANG_SCAN_DEPS_BUILD=false \
    -DLLVM_TOOL_LLVM_AR_BUILD=false \
    -DLLVM_TOOL_LLVM_NM_BUILD=false \
    -DLLVM_TOOL_LLVM_OBJDUMP_BUILD=false \
    -DLLVM_TOOL_LLVM_OBJCOPY_BUILD=false \
    -DLLVM_TOOL_LLVM_READOBJ_BUILD=false \
    -DCOMPILER_RT_DEFAULT_TARGET_ONLY=true \
    -DLIBCXX_ENABLE_STATIC=false \
    -DLIBCXX_USE_COMPILER_RT=true \
    -DLIBCXXABI_ENABLE_STATIC=false \
    -DLIBCXXABI_USE_COMPILER_RT=true \
    -DLIBUNWIND_ENABLE_STATIC=false \
    -DLIBUNWIND_USE_COMPILER_RT=true
    #-DLLVM_BINUTILS_INCDIR=/usr/include \
