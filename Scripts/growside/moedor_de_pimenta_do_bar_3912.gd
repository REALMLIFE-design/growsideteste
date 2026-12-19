class_name MoedorDePimentaDoBarLote3912
extends RefCounted

## Fatia 3912: Moedor de Pimenta do Bar, A pimenta era moida para os pratos do bar..

const PRECO_PIMENTA_3912 := 9575
const GORJETA_PIMENTA_3912 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIMENTA_3912)
	comprada = true

static func gorjeta_pimenta_3912() -> int:
	return GORJETA_PIMENTA_3912 if comprada else 0
