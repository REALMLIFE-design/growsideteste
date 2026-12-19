class_name BandeiraDeFeiraDaEsquina
extends RefCounted

## Fatia 1534: a bandeira de feira na esquina anunciava o dia da fruta barata e a visita que via a bandeira chegava cedo pra garantir a caixa e cada visita rendia prata

const PRECO_bandeirafeira := 3451
const GORJETA_bandeirafeira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bandeirafeira)
	comprada = true

static func gorjeta_bandeirafeira() -> int:
	return GORJETA_bandeirafeira if comprada else 0
