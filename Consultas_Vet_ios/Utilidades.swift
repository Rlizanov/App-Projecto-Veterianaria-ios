import UIKit

class Utilidades {
    
    // Función estática para mostrar cualquier alerta
    static func mostrarAlerta(en viewController: UIViewController, titulo: String, mensaje: String, accionOK: (() -> Void)? = nil) {
        
        // 1. Creamos la alerta visual
        let alerta = UIAlertController(title: titulo, message: mensaje, preferredStyle: .alert)
        
        // 2. Creamos el botón "OK"
        let botonOK = UIAlertAction(title: "Aceptar", style: .default) { _ in
            // Esto ejecuta un código extra (si lo envías) cuando el usuario presiona Aceptar
            accionOK?()
        }
        
        // 3. Agregamos el botón a la alerta
        alerta.addAction(botonOK)
        
        // 4. Mostramos la alerta en la pantalla usando el Hilo Principal (vital para la UI)
        DispatchQueue.main.async {
            viewController.present(alerta, animated: true)
        }
    }
}
