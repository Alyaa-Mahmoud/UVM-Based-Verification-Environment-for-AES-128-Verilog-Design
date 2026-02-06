//That macro is only needed in **classes** for registration
class subscriber extends uvm_subscriber #(sequence_item);
    `uvm_component_utils(subscriber)


    sequence_item seq_item;
    uvm_analysis_imp #(sequence_item , subscriber) sub_ai;
    real cov;

    covergroup sub_group;

        IN_TEXT : coverpoint seq_item.plain_text {
            bins zero_val = {128'h0};                 
            bins max_val  = {~128'h0};        
            bins random_data[8] = default;
        }

        KEY : coverpoint seq_item.cipher_key {
            bins zero_key = {128'h0};                 
            bins max_key  = {~128'h0};     
            bins key_range[4] = default;
        }

    endgroup

    function new(string name = "subscriber", uvm_component parent = null);
        super.new(name, parent);
        sub_group = new();
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        seq_item = sequence_item::type_id::create("seq_item"); 
        sub_ai = new("sub_ai" , this);
        $display("SUBSCRIBER BUILD PHASE");
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        $display("SUBSCRIBER CONNECT PHASE");
    endfunction

    //the only one task bc it consumes time
    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        $display("SUBSCRIBER RUN PHASE");
    endtask

    function void write(sequence_item t);
        seq_item = t; //receive data from monitor in this func and seq_item contains the data
        sub_group.sample();
    endfunction

    function void extract_phase(uvm_phase phase);
        super.extract_phase(phase);
        cov = sub_group.get_coverage();
    endfunction
endclass
