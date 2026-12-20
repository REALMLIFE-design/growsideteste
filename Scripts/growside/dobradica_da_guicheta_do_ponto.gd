class_name DobradicaDaGuichetaDoPonto
extends RefCounted

## Fatia 3297: A dobradica rangenta da guicheta do ponto, que o Levi aperta com alicate pra porta da janelinha fechar redonda.

const PRECO_DOBRADICAGUICHETA := 8740
const GORJETA_DOBRADICAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DOBRADICAGUICHETA)
	comprada = true

static func gorjeta_dobradicaguicheta() -> int:
	return GORJETA_DOBRADICAGUICHETA if comprada else 0
