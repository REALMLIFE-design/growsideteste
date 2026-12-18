class_name RebiteDaGuichetaDoPonto
extends RefCounted

## Fatia 3342: O rebite cego da guicheta do ponto, posto na forja e nunca mais mexido, firme de cem linhas.

const PRECO_REBITEGUICHETA := 8875
const GORJETA_REBITEGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_REBITEGUICHETA)
	comprada = true

static func gorjeta_rebiteguicheta() -> int:
	return GORJETA_REBITEGUICHETA if comprada else 0
