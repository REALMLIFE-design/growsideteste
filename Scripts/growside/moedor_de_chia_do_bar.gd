class_name MoedorDeChiaDoBar
extends RefCounted

## Fatia 4072: Moedor de Chia do Bar, A chia era moida para as bebidas do bar..

const PRECO_CHIA_MOEDOR := 9735
const GORJETA_CHIA_MOEDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHIA_MOEDOR)
	comprada = true

static func gorjeta_chia_moedor() -> int:
	return GORJETA_CHIA_MOEDOR if comprada else 0
