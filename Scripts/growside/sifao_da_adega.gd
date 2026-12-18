class_name SifaoDaAdega
extends RefCounted

## Fatia 2670: o sifao da adega que tirava o vinho do tonel sem derramar uma gota, herdado do avo do dono

const PRECO_SIFAO := 6859
const GORJETA_SIFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SIFAO)
	comprada = true

static func gorjeta_sifao() -> int:
	return GORJETA_SIFAO if comprada else 0
