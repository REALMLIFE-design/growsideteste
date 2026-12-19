class_name ApitoDaGuichetaDoPonto
extends RefCounted

## Fatia 3147: o apito da guicheta do ponto de metal curto avisou a troca de turno do bilheteiro com um assobio só e a visita que ouviu o apito da guicheta trocou o bilhete na hora certa e cada visita rendia prata

const PRECO_APITOGUICHETA := 8290
const GORJETA_APITOGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_APITOGUICHETA)
	comprada = true

static func gorjeta_apitoguicheta() -> int:
	return GORJETA_APITOGUICHETA if comprada else 0
