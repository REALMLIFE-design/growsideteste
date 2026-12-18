class_name PosteDeAvisoDaEsquina
extends RefCounted

## Fatia 1384: o poste de aviso na esquina carregava o cartaz da festa do dia e a visita que parava pra ler o cartaz já saia combinando com quem passava e cada visita rendia prata

const PRECO_POSTEAVISO := 3001
const GORJETA_POSTEAVISO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_POSTEAVISO)
	comprada = true

static func gorjeta_posteaviso() -> int:
	return GORJETA_POSTEAVISO if comprada else 0
