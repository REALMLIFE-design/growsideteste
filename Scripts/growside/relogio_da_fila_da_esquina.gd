class_name RelogioDaFilaDaEsquina
extends RefCounted

## Fatia 2914: o relogio da fila da esquina de parede da banca marcava a hora do onibus com atraso amigo e a visita que conferiu o relogio da fila nunca perdeu a van e cada visita rendia prata

const PRECO_RELOGIOFILA := 7591
const GORJETA_RELOGIOFILA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RELOGIOFILA)
	comprada = true

static func gorjeta_relogiofila() -> int:
	return GORJETA_RELOGIOFILA if comprada else 0
