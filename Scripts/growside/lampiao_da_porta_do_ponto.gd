class_name LampiaoDaPortaDoPonto
extends RefCounted

## Fatia 1917: o lampião da porta do ponto acendia antes da primeira encomenda da manhã e a visita que chegava sob o lampião da porta do ponto já entrava com o recado do bairro e cada visita rendia prata

const PRECO_lampiaoporta := 4600
const GORJETA_lampiaoporta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_lampiaoporta)
	comprada = true

static func gorjeta_lampiaoporta() -> int:
	return GORJETA_lampiaoporta if comprada else 0
