//
//  LoginViewController.swift
//  Flash Chat IOS26
//
//  Created by 程式猿 on 2021/3/1.
//

import UIKit
import FirebaseAuth

class LoginViewController: UIViewController {
    
    @IBOutlet weak var emailTextfield: UITextField!
    @IBOutlet weak var passwordTextfield: UITextField!
    
    
    @IBAction func loginPressed(_ sender: UIButton) {
        guard
            let email = emailTextfield.text?.trimmingCharacters(in: .whitespacesAndNewlines),
            let password = passwordTextfield.text,
            !email.isEmpty,
            !password.isEmpty
        else {
            presentAlert(title: "缺少資料", message: "請輸入電子郵件與密碼。")
            return
        }
        
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] _, error in
            if let error = error {
                self?.presentAlert(title: "登入失敗", message: error.localizedDescription)
                return
            }
            self?.performSegue(withIdentifier: Constants.loginSegue, sender: self)
        }
    }
    
    private func presentAlert(title: String, message: String) {
        DispatchQueue.main.async { [weak self] in
            let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "知道了", style: .default))
            self?.present(alert, animated: true)
        }
    }
}
