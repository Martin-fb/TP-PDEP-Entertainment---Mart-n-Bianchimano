import Entradas.Entrada

class Abono{
    method montoAPagar(entrada, productora)
    method bonificar() {}
}

class Fan inherits Abono{
    override method montoAPagar(entrada, productora) = entrada.PrecioFinal(productora)
}
class Vip inherits Abono{
    var property porcentajeDescuento 
    override method montoAPagar(entrada, productora) = entrada.PrecioFinal(productora) - entrada.PrecioFinal(productora) * porcentajeDescuento
    override method bonificar(){
        porcentajeDescuento += 0.01
    }
}