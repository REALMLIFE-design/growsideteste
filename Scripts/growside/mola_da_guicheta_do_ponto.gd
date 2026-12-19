class_name MolaDaGuichetaDoPonto
extends RefCounted

## Fatia 3302: A mola da guicheta que faz a portinhola bater de volta, tlim-tlim, anunciando passagem vendida.

const PRECO_MOLAGUICHETA := 8755
const GORJETA_MOLAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOLAGUICHETA)
	comprada = true

static func gorjeta_molaguicheta() -> int:
	return GORJETA_MOLAGUICHETA if comprada else 0
