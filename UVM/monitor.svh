class monitor extends uvm_monitor;
    `uvm_component_utils(monitor)
    sequence_item seq_item;
    virtual intf intf_mon;
    uvm_analysis_port#(sequence_item) mon_ap;

    function new(string name = "monitor", uvm_component parent = null);
        super.new(name, parent);
    endfunction


    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        seq_item = sequence_item::type_id::create("seq_item"); 
        mon_ap = new("mon_ap" , this);

        if(!uvm_config_db#(virtual intf)::get(this,"","mon_vif", intf_mon))
           `uvm_fatal(get_full_name(), "Error!")
        $display("MONITOR BUILD PHASE");
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        $display("MONITOR CONNECT PHASE");
    endfunction

    //the only one task bc it consumes time
    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        forever begin
            #5ns;
            seq_item.plain_text  = intf_mon.plain_text;
            seq_item.cipher_key  = intf_mon.cipher_key;
            seq_item.cipher_text = intf_mon.cipher_text;

            $display("TIME = %t , MONITOR: IN = %d , KEY = %d , OUT = %d", $realtime , intf_mon.plain_text
            , intf_mon.cipher_key , intf_mon.cipher_text );
            
            mon_ap.write(seq_item);
        end
        $display("MONITOR RUN PHASE");
    endtask

endclass
