class_name PainelDePrecosDaEsquina
extends RefCounted

## Fatia 3895: Painel de Precos da Esquina, O painel de precos da esquina destacava os produtos da banca..

const PRECO_PAINEL_PRECOS := 9558
const GORJETA_PAINEL_PRECOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PAINEL_PRECOS)
	comprada = true

static func gorjeta_painel_precos() -> int:
	return GORJETA_PAINEL_PRECOS if comprada else 0
