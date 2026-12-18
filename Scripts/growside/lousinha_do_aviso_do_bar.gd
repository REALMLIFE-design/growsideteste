class_name LousinhaDoAvisoDoBar
extends RefCounted

## Fatia 2892: a lousinha do aviso do bar pendurava na porta com o giz do dia e a visita que lia a lousinha do aviso sabia do dia da moqueca da casa e cada visita rendia prata

const PRECO_LOUSINHAVISO := 7525
const GORJETA_LOUSINHAVISO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LOUSINHAVISO)
	comprada = true

static func gorjeta_lousinhaviso() -> int:
	return GORJETA_LOUSINHAVISO if comprada else 0
