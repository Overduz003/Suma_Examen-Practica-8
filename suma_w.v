module suma_w(
	input MAX10_CLK1_50,
	input [9:0] SW, 
	input [1:0] KEY,
	output [0:6] HEX0, HEX1, HEX2, HEX4, HEX5
);

wire [6:0] malinche;


suma_examen DUT1 (
	.clk(MAX10_CLK1_50),
	.rst(~KEY[0]), 
	.start(~KEY[1]),
	.valor_A(SW[3:0]),
	.suma_total(malinche)
);


BCD_4display valor (
	.bcd_in(SW[3:0]), 
	.D_un(HEX4),
	.D_de(HEX5),
	.D_ce(),
	.D_mi()
);

BCD_4display resultado (
	.bcd_in(malinche), 
	.D_un(HEX0),
	.D_de(HEX1),
	.D_ce(HEX2),
	.D_mi()
	
);

endmodule