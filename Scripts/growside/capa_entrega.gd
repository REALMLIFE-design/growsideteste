extends RefCounted
class_name CapaDaEntrega

## Fatia 243: a capa da entrega, comprada na Loja por R$240.
## Capa no ombro pra correr entrega: quem chega rápido antes do
## tempo virar ganha gorjeta da central — entrega da Smokeway
## concluída com mais da metade do prazo sobrando paga +R$15 sujo.

const PRECO_CAPA := 240
const BONUS_RAPIDA := 15

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_CAPA):
        return false
    comprada = true
    return true

static func bonus_rapida(no_prazo_folgado: bool) -> int:
    if comprada and no_prazo_folgado:
        return BONUS_RAPIDA
    return 0
