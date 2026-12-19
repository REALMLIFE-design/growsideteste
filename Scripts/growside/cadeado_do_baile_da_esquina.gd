class_name CadeadoDoBaileDaEsquina
extends RefCounted

## Fatia 3444: Cadeado do baile, o cadeado do baile na esquina trancava a porta do salao e guardava a festa ate sabado.

const PRECO_CADEADOBAILE := 9107
const GORJETA_CADEADOBAILE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CADEADOBAILE)
	comprada = true

static func gorjeta_cadeadobaile() -> int:
	return GORJETA_CADEADOBAILE if comprada else 0
