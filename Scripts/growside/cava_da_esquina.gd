class_name CavaDaEsquina
extends RefCounted

## Fatia 2409: A cava de ferro enterrada no meio-fio, que segura o toldo da barraca de frutas contra o vento e já desafiou tres temporais.

const PRECO_cava := 6076
const GORJETA_cava := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cava)
	comprada = true

static func gorjeta_cava() -> int:
	return GORJETA_cava if comprada else 0
