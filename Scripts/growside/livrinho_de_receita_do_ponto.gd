class_name LivrinhoDeReceitaDoPonto
extends RefCounted

## Fatia 1447: o livrinho de receita encardido no balcão do ponto guardava o segredo do bolo e a visita que folheava o livrinho saía com uma receita anotada no guardanapo e cada visita rendia prata

const PRECO_livrereceita := 3190
const GORJETA_livrereceita := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_livrereceita)
	comprada = true

static func gorjeta_livrereceita() -> int:
	return GORJETA_livrereceita if comprada else 0
