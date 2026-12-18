class_name CasaDePassarinhoDoQuintal
extends RefCounted

## Fatia 1431: a casa de passarinho no galho do quintal era de quem quisesse morar e a visita que via o sabiá entrando e saindo ficava olhando esquecendo da hora e cada visita rendia prata

const PRECO_casapassaro := 3142
const GORJETA_casapassaro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_casapassaro)
	comprada = true

static func gorjeta_casapassaro() -> int:
	return GORJETA_casapassaro if comprada else 0
