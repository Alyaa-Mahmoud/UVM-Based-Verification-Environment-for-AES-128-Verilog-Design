class env extends uvm_env;
    `uvm_component_utils(env)
    function new(string name = "env", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    agent agn;
    subscriber sub;
    scoreboard scb;
    virtual intf intf_env;

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        scb   = scoreboard::type_id::create("scb", this);
        sub = subscriber::type_id::create("sub", this);
        agn = agent::type_id::create("ag", this);

        if(!uvm_config_db#(virtual intf)::get(this,"","env_vif",intf_env))
            `uvm_fatal(get_full_name(), "Error!")
        uvm_config_db #(virtual intf)::set(this,"ag","ag_vif" , intf_env);

        $display("ENV BUILD PHASE");
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        agn.agent_ap.connect(scb.scb_ai);
        agn.agent_ap.connect(sub.sub_ai);
        $display("ENV CONNECT PHASE");
    endfunction

    //the only one task bc it consumes time
    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        $display("ENV RUN PHASE");
    endtask
endclass
