class_name SacolinhaDoMarmitexDoPonto
extends RefCounted

## Fatia 2977: a sacolinha do marmitex do ponto amarrada de nó duplo balançava na mão do passageiro e a visita que trocou o pão da sacolinha do marmitex virou parceiro de viagem e cada visita rendia prata

const PRECO_SACOLINHAMARMITEX := 7780
const GORJETA_SACOLINHAMARMITEX := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SACOLINHAMARMITEX)
	comprada = true

static func gorjeta_sacolinhamarmitex() -> int:
	return GORJETA_SACOLINHAMARMITEX if comprada else 0
