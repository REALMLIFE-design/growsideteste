class_name SemáforoDaEsquina
extends RefCounted

## Fatia 1644: o semáforo da esquina dava o sinal do travessia do movimento da avenida e a visita que esperava o semáforo fechou a conversa no verde e cada visita rendia prata

const PRECO_semaforo := 3781
const GORJETA_semaforo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_semaforo)
	comprada = true

static func gorjeta_semaforo() -> int:
	return GORJETA_semaforo if comprada else 0
