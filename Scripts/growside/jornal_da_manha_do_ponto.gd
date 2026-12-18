class_name JornalDaManhaDoPonto
extends RefCounted

## Fatia 1947: o jornal da manhã do ponto chegava dobrado com o pão na sacola da banca e a visita que lia o jornal da manhã do ponto comentava a manchete antes do café e cada visita rendia prata

const PRECO_jornalmanha := 4690
const GORJETA_jornalmanha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_jornalmanha)
	comprada = true

static func gorjeta_jornalmanha() -> int:
	return GORJETA_jornalmanha if comprada else 0
