class_name EscadinhaDeMadeiraDoQuintal
extends RefCounted

## Fatia 1981: a escadinha de madeira do quintal alcançava a manga da copa com o range do degrau e a visita que subiu na escadinha de madeira do quintal colheu a fruta do ponto alto e cada visita rendia prata

const PRECO_ESCADINHAMADEIRA := 4792
const GORJETA_ESCADINHAMADEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESCADINHAMADEIRA)
	comprada = true

static func gorjeta_escadinhamadeira() -> int:
	return GORJETA_ESCADINHAMADEIRA if comprada else 0
