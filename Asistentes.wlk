import Entradas.Entrada
import Abonos.Abono

class Asistente{
    const property tipoDeAbono
    var property historialDeEntradas = []
    var property dineroDisponible

    method comprarEntrada(banda, fecha, productora) {
        if(dineroDisponible <= 0){
            // self.error("Saldo Insuficiente")
            throw new ExcepcionSaldoInsuficiente(message = "Saldo Insuficiente")
        }
        const entrada = new Entrada (banda = banda, fecha = fecha)
        const montoAPagar = tipoDeAbono.montoAPagar(entrada,productora)
        dineroDisponible -= montoAPagar
        historialDeEntradas.add(entrada)
    }
    method entradasAnioAnterior(anioActual){
        const anioAnterior = anioActual - 1
        return historialDeEntradas.filter({e => e.fecha() == anioAnterior})
    }
}

class ExcepcionSaldoInsuficiente inherits Exception {}