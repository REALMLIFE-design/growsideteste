class_name CrachaDoVendedor
extends RefCounted

## Crachá do Vendedor: R$220 na Loja do celular. O crachá de pano
## no peito do vendedor da gangue: fregues confia mais, a fila anda
## e a venda passiva do ponto sai 10% mais rápido.

const PRECO_CRACHA := 220
const FATOR_CRACHA := 0.9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CRACHA):
		return false
	comprada = true
	return true

static func fator_cracha() -> float:
	if comprada:
		return FATOR_CRACHA
	return 1.0
