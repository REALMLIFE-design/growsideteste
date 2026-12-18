class_name ArvoreDaSombraDaEsquina
extends RefCounted

## Fatia 2064: a arvore da sombra da esquina abrigou a roda da conversa com as raízes no asfalto de sempre e a turma que escolheu a sombra da arvore da sombra da esquina e cada visita rendia prata

const PRECO_ARVORESOMBRA := 5041
const GORJETA_ARVORESOMBRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ARVORESOMBRA)
	comprada = true

static func gorjeta_rvoresombra() -> int:
	return GORJETA_ARVORESOMBRA if comprada else 0
