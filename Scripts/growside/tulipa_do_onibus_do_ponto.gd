class_name TulipaDoOnibusDoPonto
extends RefCounted

## Fatia 2792: a tulipa do onibus do ponto acesa de noite era a lanterna da cabine velha e a visita que via a tulipa acesa sabia que o onibus da linha chegava e cada visita rendia prata

const PRECO_TULIPA := 7225
const GORJETA_TULIPA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TULIPA)
	comprada = true

static func gorjeta_tulipa() -> int:
	return GORJETA_TULIPA if comprada else 0
