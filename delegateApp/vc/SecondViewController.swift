//
//  SecondViewController.swift
//  delegateApp
//
//  Created by Yerkegali Abubakirov on 09.04.2026.
//

import UIKit

protocol addContactProtocol {
    func addContact(_ contact: String)
}


class SecondViewController: UIViewController, UIGestureRecognizerDelegate {

    @IBOutlet weak var myview: UIView!
    @IBOutlet weak var textField: UITextField!
    
    var delegate:addContactProtocol?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        myview.layer.cornerRadius = 20
        
        let tap:UITapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(dismissView))
        
        tap.delegate = self
        
        view.addGestureRecognizer(tap)
    }
    
    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldReceive touch: UITouch) -> Bool {
        if touch.view!.isDescendant(of: myview) {
            return false
        } else {
            return true
        }
    }

    
    @objc func dismissView() {
        dismiss(animated: true)
    }

    @IBAction func addButtonTapped(_ sender: Any) {
        delegate?.addContact(textField.text ?? "")
        dismiss(animated: true)
    }
 
}
