class_name ApitoDoMotoristaDoPonto
extends RefCounted

## Fatia 3072: o apito do motorista do ponto de metal amarelado avisava a largada sem gastar a voz e a visita que ouviu o apito do motorista entrou no banco certo a tempo e cada visita rendia prata

const PRECO_APITOMOTORISTA := 8065
const GORJETA_APITOMOTORISTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_APITOMOTORISTA)
	comprada = true

static func gorjeta_apitomotorista() -> int:
	return GORJETA_APITOMOTORISTA if comprada else 0
