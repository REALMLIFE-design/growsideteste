class_name BancoDeRuaDoPonto
extends RefCounted

## Fatia 2817: o banco de rua do ponto era o banco de cimento da praça em frente e a visita que sentava no banco de rua dividia o pão com o amigo da espera e cada visita rendia prata

const PRECO_BANCORUA := 7300
const GORJETA_BANCORUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCORUA)
	comprada = true

static func gorjeta_bancorua() -> int:
	return GORJETA_BANCORUA if comprada else 0
