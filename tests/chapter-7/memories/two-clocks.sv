// Copyright (C) 2026  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC

/*
:name: memories-two-clocks
:description: A memory written and read back on one clock and read on another (the font memory of lowRISC's display, fstore2.v, beside the Lumiere GPU): a true dual-port RAM with independent clocks, which block RAM provides
:tags: 7.4.4
:top_module: top
*/
module top (
    input  logic        clk,
    input  logic        we,
    input  logic [10:0] wa,
    input  logic [7:0]  wd,
    output logic [7:0]  rb,
    input  logic        pclk,
    input  logic [10:0] ra,
    output logic [7:0]  rd
);
    logic [7:0] mem [0:2047];
    always_ff @(posedge pclk)
        rd <= mem[ra];
    always_ff @(posedge clk) begin
        if (we) mem[wa] <= wd;
        rb <= mem[wa];
    end
endmodule
