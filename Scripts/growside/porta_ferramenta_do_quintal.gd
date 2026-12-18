class_name PortaFerramentaDoQuintal
extends RefCounted

## Fatia 1316: o porta-ferramenta de pregos na parede do quintal tinha cada ferramenta no seu lugar e a visita que pedia emprestado devolvia no lugar certo e virava de confiança e cada visita rendia prata

const PRECO_FERRAMENTA := 2797
const GORJETA_FERRAMENTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FERRAMENTA)
	comprada = true

static func gorjeta_ferramenta() -> int:
	return GORJETA_FERRAMENTA if comprada else 0
