
class random_seq extends uvm_sequence #(sequence_item);
    `uvm_object_utils(random_seq)
    sequence_item seq_item;
    int num = 50;

    function new(string name = "random_seq");
        super.new(name);
    endfunction

    task body();
    repeat(num) begin
        seq_item = sequence_item::type_id::create("seq_item");
        start_item(seq_item);
            assert(seq_item.randomize());
        $display("TIME = %t , SEQUENCER: IN = %d , KEY = %d", $realtime , seq_item.plain_text
        , seq_item.cipher_key);
        finish_item(seq_item);
    end
    endtask
endclass 