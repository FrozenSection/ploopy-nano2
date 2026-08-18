/* SPDX-License-Identifier: GPL-2.0-or-later */

#pragma once

/*
 * Keep every valid stock EEPROM index in bounds while fixing the sensor at
 * 1200 CPI. The Ploopy code stores an array index, not the CPI value itself.
 */
#define PLOOPY_DPI_OPTIONS { 1200, 1200, 1200, 1200, 1200 }
#define PLOOPY_DPI_DEFAULT 0

/* Match Ploopy's shipping "natural_dragscroll_toggle" variant. */
#undef PLOOPY_DRAGSCROLL_MOMENTARY
#define PLOOPY_DRAGSCROLL_INVERT
