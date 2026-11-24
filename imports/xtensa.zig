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
    pub inline fn XTOS_SET_INTLEVEL(comptime intlevel: u4) u32 {
        comptime var buffer: [20]u8 = undefined;
        const asm_instructions = comptime std.fmt.bufPrint(&buffer, "rsil %[ret], {d}\n", .{intlevel}) catch unreachable;
        return asm volatile (asm_instructions
            : [ret] "=r" (-> u32),
            :
            : .{ .memory = true });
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
