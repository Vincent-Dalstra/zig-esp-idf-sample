const std = @import("std");

const assert = std.debug.assert;

/// The ERI is a bus internal to each Xtensa core. It connects, amongst others, to the debug interface, where it
/// allows reading/writing the same registers as available over JTAG.
///
/// Rewritten from: esp-idf-v6.1/xtensa/components/xtensa/eri.c and include/eri.h
pub const eri = struct {

    // Note: as far as I can see, no register has an addr greater than 0x20000000
    // At least, none that the esp-idf uses.
    // Therefore, I have chosen u32 for convenience
    const Addr = u32;

    /// Read from an 'external register'
    pub inline fn read(addr: eri.Addr) u32 {
        return asm volatile (
            \\RER %[ret], %[addr]
            : [ret] "=r" (-> u32),
            : [addr] "r" (addr),
            : .{});
    }

    /// Write to an 'external register'
    pub inline fn write(addr: eri.Addr, data: u32) void {
        asm volatile (
            \\WER %[data], %[addr]
            :
            : [addr] "r" (addr),
              [data] "r" (data),
            : .{});
    }
};

// Rewritten from: esp-idf-v6.1/components/xtensa/include/xtensa/xtruntime.h:91:10
// partial rewrite - only what's been needed so far
pub const xtruntime = struct {
    pub inline fn XTOS_SET_INTLEVEL(intlevel: u4) u32 {
        return switch (intlevel) {
            0 => asm volatile (
                \\rsil %[ret], 0
                : [ret] "=r" (-> u32),
                :
                : .{ .memory = true }),
            1 => asm volatile (
                \\rsil %[ret], 1
                : [ret] "=r" (-> u32),
                :
                : .{ .memory = true }),
            2 => asm volatile (
                \\rsil %[ret], 2
                : [ret] "=r" (-> u32),
                :
                : .{ .memory = true }),
            3 => asm volatile (
                \\rsil %[ret], 3
                : [ret] "=r" (-> u32),
                :
                : .{ .memory = true }),
            4 => asm volatile (
                \\rsil %[ret], 4
                : [ret] "=r" (-> u32),
                :
                : .{ .memory = true }),
            5 => asm volatile (
                \\rsil %[ret], 5
                : [ret] "=r" (-> u32),
                :
                : .{ .memory = true }),
            6 => asm volatile (
                \\rsil %[ret], 6
                : [ret] "=r" (-> u32),
                :
                : .{ .memory = true }),
            7 => asm volatile (
                \\rsil %[ret], 7
                : [ret] "=r" (-> u32),
                :
                : .{ .memory = true }),
            8 => asm volatile (
                \\rsil %[ret], 8
                : [ret] "=r" (-> u32),
                :
                : .{ .memory = true }),
            9 => asm volatile (
                \\rsil %[ret], 9
                : [ret] "=r" (-> u32),
                :
                : .{ .memory = true }),
            10 => asm volatile (
                \\rsil %[ret], 10
                : [ret] "=r" (-> u32),
                :
                : .{ .memory = true }),
            11 => asm volatile (
                \\rsil %[ret], 11
                : [ret] "=r" (-> u32),
                :
                : .{ .memory = true }),
            12 => asm volatile (
                \\rsil %[ret], 12
                : [ret] "=r" (-> u32),
                :
                : .{ .memory = true }),
            13 => asm volatile (
                \\rsil %[ret], 13
                : [ret] "=r" (-> u32),
                :
                : .{ .memory = true }),
            14 => asm volatile (
                \\rsil %[ret], 14
                : [ret] "=r" (-> u32),
                :
                : .{ .memory = true }),
            15 => asm volatile (
                \\rsil %[ret], 15
                : [ret] "=r" (-> u32),
                :
                : .{ .memory = true }),
        };
    }

    pub inline fn XTOS_RESTORE_INTLEVEL(restoreval: u32) void {
        asm volatile (
            \\wsr.ps %[val]
            \\rsync
            :
            : [val] "r" (restoreval),
            : .{ .memory = true });
    }
};

// Rewritten from: esp-idf-v6.1/components/xtensa/include/xt_instr_macros.h
// partial rewrite - only what's been needed so far
pub const xt_instr_macros = struct {
    pub inline fn RSR(addr: u32) u32 {
        return asm volatile (
            \\RSR %[ret], %[addr]
            : [ret] "=r" (-> u32),
            : [addr] "i" (addr),
            : .{});
    }
};
