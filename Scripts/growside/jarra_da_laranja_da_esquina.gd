class_name JarraDaLaranjaDaEsquina
extends RefCounted

## Fatia 3029: a jarra da laranja da esquina de vidro grosso esperava o suco espremido da manha e a visita que esperou a jarra da laranja encher tomou o primeiro copo da fornada e cada visita rendia prata

const PRECO_JARRALARANJA := 7936
const GORJETA_JARRALARANJA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JARRALARANJA)
	comprada = true

static func gorjeta_jarralaranja() -> int:
	return GORJETA_JARRALARANJA if comprada else 0
