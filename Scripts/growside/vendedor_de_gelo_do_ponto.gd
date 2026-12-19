class_name VendedorDeGeloDoPonto
extends RefCounted

## Fatia 1937: o vendedor de gelo do ponto chegava de caminhão antes do sol fechar a caixa e a visita que comprava do vendedor de gelo do ponto levava o saco no ombro contando o caminho e cada visita rendia prata

const PRECO_vendogelo := 4660
const GORJETA_vendogelo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_vendogelo)
	comprada = true

static func gorjeta_vendogelo() -> int:
	return GORJETA_vendogelo if comprada else 0
