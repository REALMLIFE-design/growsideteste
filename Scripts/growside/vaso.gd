extends RefCounted
class_name VasoDaPorta

## Fatia 166: o vaso de samambaia, comprado na Loja por R$160: o
## vaso de barro que a comadre do fim de rua doa com a muda dentro —
## porta com tapete e vaso verde vira casa de gente estudada: com o
## tapete na porta, a cobrança do fiado leva 20% da brisa do bolso
## em vez de 30%.

const PRECO_VASO := 160
const REDUCAO_EXTRA := 0.10

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_VASO):
		return false
	comprado = true
	return true

static func reducao_extra() -> float:
	if comprado:
		return REDUCAO_EXTRA
	return 0.0
