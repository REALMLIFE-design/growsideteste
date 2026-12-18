class_name CaixaDoLivroDoPonto
extends RefCounted

## Fatia 2842: a caixa do livro do ponto guardava o livro de troca do passageiro da roça e a visita que pegava o livro da caixa devolvia no outro fim de semana com o outro livro e cada visita rendia prata

const PRECO_CAIXALIVRO := 7375
const GORJETA_CAIXALIVRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXALIVRO)
	comprada = true

static func gorjeta_caixalivro() -> int:
	return GORJETA_CAIXALIVRO if comprada else 0
