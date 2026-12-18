class_name TampaDoBaldeDoAdego
extends RefCounted

## Fatia 2950: a tampa do balde do adego de tampa de lata encaixava justa e mantia a agua fresca da manha e a visita que ergueu a tampa do balde achou o gole mais frio da casa e cada visita rendia prata

const PRECO_TAMPABALDE := 7699
const GORJETA_TAMPABALDE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPABALDE)
	comprada = true

static func gorjeta_tampabalde() -> int:
	return GORJETA_TAMPABALDE if comprada else 0
