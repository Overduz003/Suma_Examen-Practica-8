module suma_examen (
	input clk, rst, start,
	input [3:0] valor_A, //SW ---> 4 bits de entrada
	output reg [7:0] suma_total // HEX ---> Suma total
);

reg [4:0] contador;
reg [6:0] acumulador;
reg ON; 

always@(posedge clk or posedge rst) begin
		//Todo en cero 
	if(rst == 1) begin
		suma_total <= 0;
		contador <= 0;
		acumulador <= 0;
		ON <= 0;
	end 
	else if (start && !ON) begin
		ON <= 1; 
		acumulador <= 0;
		contador <= 0;
	end 
	else if (ON) begin
		if(contador <= valor_A) begin
			acumulador <= acumulador + contador;
			contador <= contador + 1; 
		end
		else begin
			suma_total <= acumulador; 
			ON <= 0; 
		end
	end
end
endmodule
		


