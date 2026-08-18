/* SPDX-License-Identifier: GPL-2.0-or-later */

#pragma once

/*
 * Change this one value when creating a different-sensitivity build.
 * Keep every valid stock EEPROM index in bounds because Ploopy stores an
 * array index, rather than the CPI value itself, in emulated EEPROM.
 */
#define NANO2_TARGET_CPI 600
#define PLOOPY_DPI_OPTIONS { NANO2_TARGET_CPI, NANO2_TARGET_CPI, NANO2_TARGET_CPI, NANO2_TARGET_CPI, NANO2_TARGET_CPI }
#define PLOOPY_DPI_DEFAULT 0

/* Match Ploopy's shipping "natural_dragscroll_toggle" variant. */
#undef PLOOPY_DRAGSCROLL_MOMENTARY
#define PLOOPY_DRAGSCROLL_INVERT
