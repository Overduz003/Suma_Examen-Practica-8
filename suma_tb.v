module suma_tb (); 
	reg clk;
   reg rst;
   reg start;
   reg [3:0] valor_A;
   wire [7:0] suma_total;
	 
suma_examen dut (

	.clk(clk),
   .rst(rst),
   .start(start),
   .valor_A(valor_A),
   .suma_total(suma_total)
);

//Generamos el reloj
always #10 clk = ~clk;

initial
	begin
		clk = 0;
		rst = 1;
		start = 0;
		valor_A = 0;
		
		$display("simulacion iniciada"); 
		#50;
		rst= 0; 
		#20; 
      valor_A = 4;
      #20 start = 1; 
      #40 start = 0; 

      #200; 
      $display("Prueba 4: Resultado = %d (Esperado: 10)", suma_total);

        
       valor_A = 15;
       #20 start = 1;
       #40 start = 0;

       #500; 
       $display("Prueba 15: Resultado = %d (Esperado: 120)", suma_total);

        valor_A = 0;
        #20 start = 1;
        #40 start = 0;
        #100;
        $display("Prueba 0: Resultado = %d (Esperado: 0)", suma_total);

        #100;
        $display("Simulación finalizada.");
        $stop; 
    end

endmodule	
		
		