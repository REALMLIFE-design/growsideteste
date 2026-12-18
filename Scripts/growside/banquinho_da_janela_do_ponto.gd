class_name BanquinhoDaJanelaDoPonto
extends RefCounted

## Fatia 3152: o banquinho da janela do ponto de perna curta encaixou no vão da bilheteria pra sentar na espera e a visita que sentou no banquinho da janela vendeu bilhete da tarde com calma e cada visita rendia prata

const PRECO_BANQUINHOJANELA := 8305
const GORJETA_BANQUINHOJANELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANQUINHOJANELA)
	comprada = true

static func gorjeta_banquinhojanela() -> int:
	return GORJETA_BANQUINHOJANELA if comprada else 0
