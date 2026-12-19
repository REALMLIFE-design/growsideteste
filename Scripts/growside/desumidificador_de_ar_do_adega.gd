class_name DesumidificadorDeArDoAdega
extends RefCounted

## Fatia 3861: Desumidificador de Ar da Adega, O desumidificador de ar da adega controlava a umidade do ambiente..

const PRECO_UMIDADE_3861 := 9524
const GORJETA_UMIDADE_3861 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_UMIDADE_3861)
	comprada = true

static func gorjeta_umidade_3861() -> int:
	return GORJETA_UMIDADE_3861 if comprada else 0
