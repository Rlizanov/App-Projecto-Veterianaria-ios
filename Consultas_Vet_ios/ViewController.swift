import UIKit
import FirebaseAuth // Indispensable para el Login

class ViewController: UIViewController {

    
    @IBOutlet weak var txtCorreo: UITextField!
    @IBOutlet weak var txtPassword: UITextField!

    override func viewDidLoad() {
        super.viewDidLoad()
        // Aseguramos que la contraseña se oculte con asteriscos
        txtPassword.isSecureTextEntry = true
    }
    
    override func viewWillAppear(_ animated: Bool) {
            super.viewWillAppear(animated)
   
            txtPassword.text = ""    
    
        }
    
    @IBAction func btnIngresar(_ sender: UIButton) {
        
        // --- PASO A: VALIDAR CAMPOS VACÍOS ---
        guard let email = txtCorreo.text, !email.isEmpty,
              let password = txtPassword.text, !password.isEmpty else {
            
           
            Utilidades.mostrarAlerta(en: self, titulo: "Atención", mensaje: "Por favor, ingresa tu correo y contraseña.")
            return
        }
        
        // --- PASO B: CONSULTAR A FIREBASE ---
        Auth.auth().signIn(withEmail: email, password: password) { resultado, error in
            
            // Si Firebase nos devuelve un error 
            if let error = error {
                Utilidades.mostrarAlerta(en: self, titulo: "Error al ingresar", mensaje: "Credenciales incorrectas o el usuario no existe.")
                print("Error interno: \(error.localizedDescription)")
                return
            }
            
            // --- PASO C: ÉXITO Y NAVEGACIÓN ---
            // Si llega a esta línea, Firebase validó todo correctamente
            print("¡Sesión iniciada! Bienvenido usuario UID: \(resultado?.user.uid ?? "")")
            
            // Le damos la orden a Xcode de ejecutar la transición que nombramos en el paso 1
            self.performSegue(withIdentifier: "irAlMenu", sender: nil)
        }
    }
}
