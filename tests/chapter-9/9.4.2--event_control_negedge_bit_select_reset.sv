// Copyright (C) 2026  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC

/*
:name: event_control_negedge_bit_select_reset
:description: An asynchronous reset taken from one bit of a vector in the event control (the Lumiere GPU, rtl/gpu/rop/atg_rop_occ.v): a flip-flop with an asynchronous clear
:tags: 9.4.2
:top_module: top
*/
module top (
    input  logic       clk,
    input  logic       rst_n,
    input  logic       d,
    output logic       q
);
    logic [1:0] rst_n_buf;
    always_ff @(posedge clk or negedge rst_n)
        if (!rst_n) rst_n_buf <= 2'b00;
        else        rst_n_buf <= {rst_n_buf[0], 1'b1};
    always @(posedge clk or negedge rst_n_buf[0])
        if (!rst_n_buf[0]) q <= 1'b0;
        else               q <= d;
endmodule
