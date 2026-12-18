class_name CaixaDeFerradoDoPonto
extends RefCounted

## Fatia 2432: A caixa de ferrado embaixo do balcao do ponto, com chave de fenda, alicate e a solucao improvisada de meio bairro.

const PRECO_caixferr := 6145
const GORJETA_caixferr := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caixferr)
	comprada = true

static func gorjeta_caixferr() -> int:
	return GORJETA_caixferr if comprada else 0
