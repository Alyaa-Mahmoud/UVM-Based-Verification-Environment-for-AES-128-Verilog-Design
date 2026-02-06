class agent extends uvm_agent;
    `uvm_component_utils(agent)

    function new(string name = "agent", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    sequencer seq;
    driver drv;
    monitor mon;
    virtual intf intf_agn;
    uvm_analysis_port#(sequence_item) agent_ap;

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        seq = sequencer::type_id::create("seq", this); //call new of sequencer 
        drv = driver::type_id::create("drv", this);
        mon = monitor::type_id::create("mon", this);
        agent_ap = new("agent_ap" , this);

        if(!uvm_config_db#(virtual intf)::get(this,"","ag_vif",intf_agn))
            `uvm_fatal(get_full_name(), "Error!")
        uvm_config_db #(virtual intf)::set(this,"drv","drv_vif" , intf_agn);
        uvm_config_db #(virtual intf)::set(this,"mon","mon_vif" , intf_agn);
        $display("AGENT BUILD PHASE");
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        mon.mon_ap.connect(agent_ap);
        drv.seq_item_port.connect(seq.seq_item_export);
        $display("AGENT CONNECT PHASE");
    endfunction

    //the only one task bc it consumes time
    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        $display("AGENT RUN PHASE");
    endtask
endclass
