#
# Arm SCP/MCP Software
# Copyright (c) 2025, Arm Limited and Contributors. All rights reserved.
#
# SPDX-License-Identifier: BSD-3-Clause
#

set(CMAKE_ASM_COMPILER
    atfe-clang-${SCP_LLVM_VERSION}
    CACHE FILEPATH "Path to the assembler.")
set(CMAKE_C_COMPILER
    atfe-clang-${SCP_LLVM_VERSION}
    CACHE FILEPATH "Path to the C compiler.")
set(CMAKE_CXX_COMPILER
    atfe-clang-${SCP_LLVM_VERSION}
    CACHE FILEPATH "Path to the C++ compiler.")

set(CMAKE_OBJCOPY
    atfe-llvm-objcopy-${SCP_LLVM_VERSION}
    CACHE FILEPATH "Path to objcopy tool.")
