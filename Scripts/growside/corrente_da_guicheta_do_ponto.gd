class_name CorrenteDaGuichetaDoPonto
extends RefCounted

## Fatia 3402: A corrente de elos que segura a portinhola da guicheta, tinindo a cada vento da última viagem.

const PRECO_CORRENTEGUICHETA := 9055
const GORJETA_CORRENTEGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORRENTEGUICHETA)
	comprada = true

static func gorjeta_correnteguicheta() -> int:
	return GORJETA_CORRENTEGUICHETA if comprada else 0
