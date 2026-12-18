class_name BancoDeRuaDaEsquina
extends RefCounted

## Fatia 2239: banco de rua onde a roda se reunia e cada visita rendia prata

const PRECO_BANCORUA := 5566
const GORJETA_BANCORUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCORUA)
	comprada = true

static func gorjeta_bancorua() -> int:
	return GORJETA_BANCORUA if comprada else 0
