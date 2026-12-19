class_name CachepoDeCrocheDoPonto
extends RefCounted

## Fatia 1392: o cachepô de crochê pendurado na janela do ponto segurava a samambaia da sogra e a visita que elogiava o crochê ouvia a história de cada ponto da linha e cada visita rendia prata

const PRECO_CACHEPO := 3025
const GORJETA_CACHEPO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CACHEPO)
	comprada = true

static func gorjeta_cachepo() -> int:
	return GORJETA_CACHEPO if comprada else 0
