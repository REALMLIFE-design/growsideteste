extends RefCounted
class_name AcordoDaMare

## Acordo da Mare: sentar na mesa com a faccao rival e fechar a
## parada. R$600 na Loja do celular: com o acordo firmado, o pedagio
## da Mare vira tributo automatico — a cada cobranca, R$100 saem da
## carteira e a pressao cai 25, sem blitz na grana suja e sem brisa
## levada. Ninguem gosta de pagar, mas ninguem gosta mais de perder
## meio cofre de vez em quando.

const PRECO_ACORDO := 600

static var firmado := false

static func firmar() -> bool:
	if firmado:
		return false
	if not Grana.gastar(PRECO_ACORDO):
		return false
	firmado = true
	return true
