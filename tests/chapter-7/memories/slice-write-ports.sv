// Copyright (C) 2026  The SymbiFlow Authors.
//
// Use of this source code is governed by a ISC-style
// license that can be found in the LICENSE file or at
// https://opensource.org/licenses/ISC
//
// SPDX-License-Identifier: ISC

/*
:name: memories-slice-write-ports
:description: An array whose entries are written a slice at a time from many processes (the Lumiere GPU's vertex cache, rtl/gpu/vf/atg_vf_vc.v): it has more write ports than any RAM primitive, so it must be built from registers (32 entries of 32 16-bit slices, as there)
:tags: 7.4.4
:top_module: top
*/
module top #(parameter N = 32, parameter S = 32) (
    input  logic                clk,
    input  logic [N*S-1:0]      we,
    input  logic [16*S-1:0]     d,
    input  logic [$clog2(N)-1:0] ra,
    output logic [16*S-1:0]     q
);
    logic [16*S-1:0] entry [0:N-1];
    for (genvar i = 0; i < N; i++) begin : g_entry
        for (genvar s = 0; s < S; s++) begin : g_slice
            always_ff @(posedge clk)
                if (we[i*S+s]) entry[i][16*s +: 16] <= d[16*s +: 16];
        end
    end
    assign q = entry[ra];
endmodule
