class_name EngradadoDeRetornoDaAdega
extends RefCounted

## Fatia 2440: O engradado de retorno empilhado no fundo da adega, moeda de troca do bairro: vazio entra, cheio sai, conta nunca fecha errado.

const PRECO_engradado := 6169
const GORJETA_engradado := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_engradado)
	comprada = true

static func gorjeta_engradado() -> int:
	return GORJETA_engradado if comprada else 0
