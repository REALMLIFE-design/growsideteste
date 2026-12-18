class_name OmbreiraDePortaDaEsquina
extends RefCounted

## Fatia 2089: a ombreira de porta da esquina marcou a altura da turma com o risco de lápis de sempre e a visita que mediu a ombreira de porta da esquina e cada visita rendia prata

const PRECO_OMBPORT := 5116
const GORJETA_OMBPORT := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_OMBPORT)
	comprada = true

static func gorjeta_ombport() -> int:
	return GORJETA_OMBPORT if comprada else 0
