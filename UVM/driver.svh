class driver extends uvm_driver #(sequence_item);
    `uvm_component_utils(driver)

    function new(string name = "driver", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    sequence_item seq_item;
    virtual intf intf_drv;

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        seq_item = sequence_item::type_id::create("seq_item"); 

        if(!uvm_config_db#(virtual intf)::get(this,"","drv_vif", intf_drv))
           `uvm_fatal(get_full_name(), "Error!")

        $display("DRIVER BUILD PHASE");
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        $display("DRIVER CONNECT PHASE");
    endfunction

    //the only one task bc it consumes time
    task run_phase(uvm_phase phase);
        super.run_phase(phase);

        forever begin
            seq_item_port.get_next_item(seq_item); //block until calling start_item //then block start_item till item_done
                intf_drv.plain_text  = seq_item.plain_text;
                intf_drv.cipher_key  = seq_item.cipher_key;
                $display("TIME = %t , DRIVER: IN = %d , KEY = %d", $realtime , seq_item.plain_text , seq_item.cipher_key);
                seq_item_port.item_done();
                #5ns;
        end
        $display("DRIVER RUN PHASE");
    endtask
endclass
