class_name MaletaDeMedicoDoBar
extends RefCounted

## Fatia 2488: A maleta de medico aposentada em cima do armario do bar, heranca do doutor da vila que atendia sentado na mesa da entrada.

const PRECO_malmedico := 6313
const GORJETA_malmedico := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_malmedico)
	comprada = true

static func gorjeta_malmedico() -> int:
	return GORJETA_malmedico if comprada else 0
