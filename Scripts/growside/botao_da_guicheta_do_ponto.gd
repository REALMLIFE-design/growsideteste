class_name BotaoDaGuichetaDoPonto
extends RefCounted

## Fatia 3387: O botao de latinha da guicheta, que o Nino aperta com o dedo em riste pra chamar o proximo da fila.

const PRECO_BOTAOGUICHETA := 9010
const GORJETA_BOTAOGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOTAOGUICHETA)
	comprada = true

static func gorjeta_botaoguicheta() -> int:
	return GORJETA_BOTAOGUICHETA if comprada else 0
