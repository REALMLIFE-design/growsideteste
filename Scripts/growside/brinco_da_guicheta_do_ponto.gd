class_name BrincoDaGuichetaDoPonto
extends RefCounted

## Fatia 3262: brinco pendurado na guicheta que balança quando o vento vira

const PRECO_BRINCOGUICHETA := 8635
const GORJETA_BRINCOGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BRINCOGUICHETA)
	comprada = true

static func gorjeta_brincoguicheta() -> int:
	return GORJETA_BRINCOGUICHETA if comprada else 0
