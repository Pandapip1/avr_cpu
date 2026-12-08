# Our changes to nanamake/avr_cpu

Branch `ours` = upstream `master` (b557e64) plus the commits below. Upstream is
https://github.com/nanamake/avr_cpu (open source, dormant since 2018, no open issues or pull requests).
Nothing has been sent upstream; the fix and feature branches (`fix/*`, `feat/*`) are prepared on this fork.

Kind: "fix at cause" = bug fixed where it is, upstreamable. "feature" = a missing capability we need, not a
bug workaround. Every commit changes the upstream testbench (sim/tb) in the same commit, which is the test.

| Commit | Bug or need | Reason | Kind | Upstream status |
|---|---|---|---|---|
| 9ef7f21 | Reset value of SP (RAMEND) is only reachable as the nested CPU.SAS.SP_RESET | RAMEND depends on the part (0x04FF default, 0x08FF ATmega328P) | feature: CPU-level parameter SP_RESET, same default | not sent (feat/cpu-sp-reset-param) |
| 8333f07 | Register file R0-R31 is not mapped into data space 0x0000-0x001F: loads read 0, stores dropped | ATmega data space starts with the registers; upstream's own test fn17 expects it and fails in upstream's committed log | fix at cause (parameter MAP_REGS, default 1, 0 keeps old layout; the parameter is a compatibility switch that should go before upstreaming) | not sent (feat/map-register-file) |
| 73f8cc2 | CALL, RCALL, ICALL and interrupt entry push the return address high byte first; AVR pushes low byte first | avr-libc, avr-gdb and simavr rely on the AVR order; timing unchanged | fix at cause, unconditional (project decision) | not sent (fix/call-ret-byte-order) |
| 763d3a5 | No acknowledge output: an interrupt controller cannot tell which request was taken | The hardware clears the flag of the serviced interrupt on entry | feature: irq_ack output | not sent (feat/irq-ack, 2 commits with 91c3190) |
| 91c3190 | irq_addr is read two clocks after the request is accepted, so the controller has to hold it | A controller that moves to the next pending vector at the acknowledge sent the CPU to the wrong vector | fix at cause: register the vector at accept | not sent (feat/irq-ack) |
| c411f88 | An interrupt still pending at the end of RETI is accepted at once | AVR always runs one more instruction after RETI (ATmega328P datasheet) | fix at cause | not sent (fix/reti-interrupt-latency) |

Note: upstream ships its testbench (sim/tb/TB.v); expected stack contents of fn41, fn42 and fn46 change with 73f8cc2.
