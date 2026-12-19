class_name GuardaChuvaDoPonto
extends RefCounted

## Fatia 2352: guarda chuva do ponto emprestado na chuva e cada visita rendia prata

const PRECO_GUACHUVA := 5905
const GORJETA_GUACHUVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUACHUVA)
	comprada = true

static func gorjeta_guachuva() -> int:
	return GORJETA_GUACHUVA if comprada else 0
