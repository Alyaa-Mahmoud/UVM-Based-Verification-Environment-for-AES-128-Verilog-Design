class sequencer extends uvm_sequencer #(sequence_item); //parameterized in uvm github i give it my seq item
    `uvm_component_utils(sequencer)

    function new(string name = "sequencer", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    sequence_item seq_item;

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        seq_item = sequence_item::type_id::create("seq_item"); //call new func of sequence_item
        $display("SEQUENCER BUILD PHASE");
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        $display("SEQUENCER CONNECT PHASE");
    endfunction

    //the only one task bc it consumes time
    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        $display("SEQUENCER RUN PHASE");
    endtask

endclass
