class_name ContaGotasDaAdega
extends RefCounted

## Fatia 2470: O conta-gotas da adega, herdado do tempo de farmacia, hoje usado pra medir essencia e corrigir receita de xarope da casa.

const PRECO_contagotas := 6259
const GORJETA_contagotas := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_contagotas)
	comprada = true

static func gorjeta_contagotas() -> int:
	return GORJETA_contagotas if comprada else 0
