// Copyright (C) 2026  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC

/*
:name: initial_rom_from_function
:description: A ROM filled by a loop in an initial block calling a function that is a case table (the Lumiere GPU's unorm8 table, rtl/gpu/vf/atg_vf_conv.v and include/atg_rop_unorm8.vh): the contents are constant, so synthesis evaluates them
:tags: 9.2.1 13.4
:top_module: top
*/
module top (
    input  logic [7:0]  a,
    output logic [31:0] q
);
    function [31:0] unorm8(input [7:0] c);
        case (c)
        8'd0:    unorm8 = 32'h00000000;
        8'd1:    unorm8 = 32'h3b808081;
        8'd2:    unorm8 = 32'h3c008081;
        8'd3:    unorm8 = 32'h3c40c0c1;
        default: unorm8 = {24'h3f8000, c};
        endcase
    endfunction
    logic [31:0] rom [0:255];
    integer r_i;
    initial
        for (r_i = 0; r_i < 256; r_i = r_i + 1)
            rom[r_i] = unorm8(r_i[7:0]);
    assign q = rom[a];
endmodule
