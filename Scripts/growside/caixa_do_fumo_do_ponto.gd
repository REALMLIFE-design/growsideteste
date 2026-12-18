class_name CaixaDoFumoDoPonto
extends RefCounted

## Fatia 2447: A caixa do fumo de palha no balcao do ponto, que o seu Nilo recheia na hora e ninguem compra sem sentar pra conversar.

const PRECO_caixfumo := 6190
const GORJETA_caixfumo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caixfumo)
	comprada = true

static func gorjeta_caixfumo() -> int:
	return GORJETA_caixfumo if comprada else 0
