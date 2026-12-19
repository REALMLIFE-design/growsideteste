class_name TampaDaPoncheiraDoAdego
extends RefCounted

## Fatia 3285: tampa de lata que guarda a poncheira empilhada no fundo

const PRECO_TAMPAPONCHEIRA := 8704
const GORJETA_TAMPAPONCHEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPAPONCHEIRA)
	comprada = true

static func gorjeta_tampponcheira() -> int:
	return GORJETA_TAMPAPONCHEIRA if comprada else 0
