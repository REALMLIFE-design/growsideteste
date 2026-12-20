extends RefCounted
class_name CapotaDoSom

## Fatia 313: a capotinha de vinil que o Levi estica por cima da
## caixa de som do carro, comprada no celular por R$250: instalar o
## som rende a gratidão do dono da loja pelo acabamento da capota.

const PRECO_CAPOTA := 250
const GRATIDAO_POR_SOM := 18

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAPOTA):
		return false
	comprada = true
	return true

static func gratidao_lojista() -> int:
	if comprada:
		return GRATIDAO_POR_SOM
	return 0
