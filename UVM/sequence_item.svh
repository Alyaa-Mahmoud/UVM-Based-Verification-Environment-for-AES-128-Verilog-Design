class sequence_item extends uvm_sequence_item;
    `uvm_object_utils(sequence_item)

    function new(string name = "sequence_item");
        super.new(name);
    endfunction

    rand bit [127:0] plain_text ;
    rand bit [127:0] cipher_key ;
    logic [127:0] cipher_text ; 

    constraint data_dist {
    // 10% chance for 0, 10% chance for All F's, 80% for random
    plain_text dist {
        128'h0                                           :/ 10,
        128'hFFFF_FFFF_FFFF_FFFF_FFFF_FFFF_FFFF_FFFF      :/ 10,
        [128'h1 : 128'hFFFF_FFFF_FFFF_FFFF_FFFF_FFFF_FFFF_FFFE] :/ 80
    };

    cipher_key dist {
        128'h0                                           :/ 10,
        128'hFFFF_FFFF_FFFF_FFFF_FFFF_FFFF_FFFF_FFFF      :/ 10,
        [128'h1 : 128'hFFFF_FFFF_FFFF_FFFF_FFFF_FFFF_FFFF_FFFE] :/ 80
    };
}
endclass
