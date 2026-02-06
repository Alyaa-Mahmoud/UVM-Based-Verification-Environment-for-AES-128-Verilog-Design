class test extends uvm_test;
    `uvm_component_utils(test)

    function new(string name = "test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual intf intf_test;
    env environment;
    random_seq aes_seq;

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        environment = env::type_id::create("environment", this);  // create env
        aes_seq = random_seq::type_id::create("aes_seq"); 

        if(!uvm_config_db#(virtual intf)::get(this,"","vif", intf_test))
            `uvm_fatal(get_full_name(), "Error!")
        uvm_config_db #(virtual intf)::set(this,"environment","env_vif" , intf_test);

        $display("TEST BUILD PHASE");
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        $display("TEST CONNECT PHASE");
    endfunction

    //the only one task bc it consumes time
    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        $display("TEST RUN PHASE");

        phase.raise_objection(this);
        aes_seq.start(environment.agn.seq);
        #5ns; 
        phase.drop_objection(this);

    endtask

    
endclass
//factory
//1) registration
//2) construction
//3) creation