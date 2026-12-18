class_name CaixaDeRolhasDaAdega
extends RefCounted

## Fatia 1935: a caixa de rolhas da adega colecionava a lembrança de cada garrafa aberta na mesa e o fregues que achava a da caixa de rolhas da adega celebrava a safra do casamento e cada visita rendia prata

const PRECO_caixarolhas := 4654
const GORJETA_caixarolhas := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caixarolhas)
	comprada = true

static func gorjeta_caixarolhas() -> int:
	return GORJETA_caixarolhas if comprada else 0
