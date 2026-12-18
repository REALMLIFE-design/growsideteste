class_name CabideiroDoBar
extends RefCounted

## Fatia 1473: o cabideiro de madeira atrás da porta do bar guardava o chapéu do freguês e a visita que pendurava o chapéu no cabideiro já sabia que ia demorar na conversa e cada visita rendia prata

const PRECO_cabideiro := 3268
const GORJETA_cabideiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cabideiro)
	comprada = true

static func gorjeta_cabideiro() -> int:
	return GORJETA_cabideiro if comprada else 0
