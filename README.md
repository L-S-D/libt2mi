# libt2mi

A lightweight C library for T2MI (DVB-T2 Modulator Interface) decapsulation.

## Overview

T2MI is defined in ETSI TS 102 773 and is used to transport DVB-T2 baseband frames over MPEG-TS. This library extracts the inner transport stream from T2MI-encapsulated satellite feeds, enabling software-based T2MI processing without special hardware support.

## Features

- Extracts inner TS from T2MI baseband frames (packet type 0x00)
- PLP (Physical Layer Pipe) filtering support
- Continuity counter and CRC error detection
- Simple callback-based API
- No external dependencies (pure C99)

## Building

```bash
make
```

This produces `libt2mi.a` (static library) and `libt2mi.so` (shared library).

## API

```c
#include <t2mi_decap.h>

// Callback for extracted TS packets
void my_callback(void *opaque, const uint8_t *pkt, uint8_t plp_id) {
    // Process 188-byte TS packet
}

// Create context
t2mi_ctx_t *ctx = t2mi_decap_create(
    0x1000,         // T2MI PID to filter
    T2MI_PLP_ALL,   // Extract all PLPs (or specific PLP ID)
    my_callback,    // Output callback
    user_data       // Passed to callback
);

// Feed TS packets containing T2MI
while (read_ts_packet(buffer)) {
    t2mi_decap_feed(ctx, buffer);
}

// Get statistics
t2mi_stats_t stats;
t2mi_decap_get_stats(ctx, &stats);

// Cleanup
t2mi_decap_destroy(ctx);
```

## Functions

| Function | Description |
|----------|-------------|
| `t2mi_decap_create()` | Create decapsulation context |
| `t2mi_decap_destroy()` | Free context and resources |
| `t2mi_decap_feed()` | Feed a 188-byte TS packet |
| `t2mi_decap_get_stats()` | Get decapsulation statistics |
| `t2mi_decap_reset_stats()` | Reset statistics counters |

## Statistics

The library tracks:
- `ts_packets_in` - Outer TS packets fed
- `t2mi_packets` - T2MI packets parsed
- `bbframes` - Baseband frames processed
- `ts_packets_out` - Inner TS packets extracted
- `errors_cc` - Continuity counter errors
- `errors_crc` - CRC errors
- `errors_sync` - Sync byte errors

## Integration

This library is used by [L-S-D/tvheadend](https://github.com/L-S-D/tvheadend) fork for T2MI support in the LinuxDVB input module.

## License

GNU General Public License v3.0 or later

## References

- ETSI TS 102 773: DVB-T2 Modulator Interface (T2-MI)
