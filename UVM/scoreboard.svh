class scoreboard extends uvm_scoreboard;
    `uvm_component_utils(scoreboard)
    int error_counter , correct_counter;

    function new(string name = "scoreboard", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    uvm_analysis_imp #(sequence_item , scoreboard) scb_ai;
    
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        scb_ai = new("scb_ai" , this);
        $display("SCOREBOARD BUILD PHASE");
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        $display("SCOREBOARD CONNECT PHASE");
    endfunction

    //the only one task bc it consumes time
    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        $display("SCOREBOARD RUN PHASE");
    endtask

    function void report_phase(uvm_phase phase);
        super.report_phase(phase);
        $display("SCOREBOARD REPORT PHASE");
        $display("ERROR COUNTER = %0d" , error_counter);
        $display("CORRECT COUNTER = %0d" , correct_counter);
    endfunction

    function void write(sequence_item t);
    int fd;                  // Variable to hold the file descriptor
    bit [127:0] exp_out;
    // NOTE: MAKE SURE THE PATH TO CODE AND FILES ARE RIGHT 
    // TIP : RUN THE PYTHON CODE ON TERMINAL FROM THE DIRECTORY 
    //       OF THE UVM SCOREBOARD TO CHECK NO ERRORS

    // Open file "key.txt" for writing

    fd = $fopen("key.txt","w");

    // Writing to file : First line writing the data , Second line writing the key

    $fdisplay(fd,"%h \n%h",t.plain_text , t.cipher_key);

    // Close the "key.txt"

    $fclose(fd);

    // "$system" task to run the python code and interact with SCOREBOARD through I/O files

    $system("python aes_enc.py");

    // Open file "output.txt" for reading

    fd = $fopen("output.txt","r");

    // Reading the output of python code through "output.txt" file

    $fscanf(fd,"%h",exp_out);

    // Close the "output.txt"

    $fclose(fd);

    // COMPARE THE ACTUAL OUTPUT AND EXPECTED OUTPUT

    if(exp_out === t.cipher_text) begin 
        $display("SUCCESS , OUT IS %h and EXP OUT IS %h ", t.cipher_text , exp_out);
        correct_counter++;
    end
    else begin
        $display("FAILURE , OUT IS %h and EXP OUT IS %h ", t.cipher_text , exp_out);  
        error_counter++;
    end
    
    endfunction
    //python instead of $sformatf + paths + variables names
endclass
