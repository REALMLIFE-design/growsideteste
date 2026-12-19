class_name MoedorDePimentaDoBar
extends RefCounted

## Fatia 3598: Moedor de Pimenta do Bar, O moedor de pimenta do bar moia a pimenta na hora sobre o prato da visita..

const PRECO_PIMENTA := 9261
const GORJETA_PIMENTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIMENTA)
	comprada = true

static func gorjeta_pimenta() -> int:
	return GORJETA_PIMENTA if comprada else 0
