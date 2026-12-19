class_name JanelaDeVitrineDoBar
extends RefCounted

## Fatia 2053: a janela de vitrine do bar exibiu as bebidas da casa com o vidro polido de sempre e o fregues que escolheu olhando a janela de vitrine do bar e cada visita rendia prata

const PRECO_JANELAVITRINE := 5008
const GORJETA_JANELAVITRINE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JANELAVITRINE)
	comprada = true

static func gorjeta_janelavitrine() -> int:
	return GORJETA_JANELAVITRINE if comprada else 0
