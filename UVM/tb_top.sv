`timescale 1ns/1ps
module tb_top;
    import uvm_pkg::*;
    `include "uvm_macros.svh";
    import pack::*;

    intf intf1(); 
    AES_Encrypt#(128,10,4) dut(intf1.plain_text , intf1.cipher_key , intf1.cipher_text);

    //run uvm environment
    initial begin
        uvm_config_db #(virtual intf)::set(null, "uvm_test_top","vif", intf1);
        run_test("test");
        //nothing should be written as finish exists 
    end

endmodule