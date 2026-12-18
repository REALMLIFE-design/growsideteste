class_name BandeirinhaDaEsquina
extends RefCounted

## Fatia 1624: a bandeirinha da esquina enfeitava o fio da festa de junho da rua e a visita que via a bandeirinha balançando já sabia que o arraiá chegou e cada visita rendia prata

const PRECO_bandeirinha := 3721
const GORJETA_bandeirinha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bandeirinha)
	comprada = true

static func gorjeta_bandeirinha() -> int:
	return GORJETA_bandeirinha if comprada else 0
