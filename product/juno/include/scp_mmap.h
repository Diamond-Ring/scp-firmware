/*
 * Arm SCP/MCP Software
 * Copyright (c) 2019-2025, Arm Limited and Contributors. All rights reserved.
 *
 * SPDX-License-Identifier: BSD-3-Clause
 */

#ifndef SCP_MMAP_H
#define SCP_MMAP_H

#define SCP_ROM_SIZE  (64 * 1024)
#define SCP_RAM_SIZE  (128 * 1024)

#if SCP_ROM_BYPASS
#define SCP_ROM_BASE  0xABE40000
#else
#define SCP_ROM_BASE  0x00000000
#endif

#define SCP_RAM_BASE  0x10000000

#ifndef BUILD_WITH_TRUSTED_RAM_SIZE
#    define TRUSTED_RAM_SIZE (256 * 1024)
#else
#    define TRUSTED_RAM_SIZE (BUILD_WITH_TRUSTED_RAM_SIZE * 1024)
#endif

#endif /* SCP_MMAP_H */
