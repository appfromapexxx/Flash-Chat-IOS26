//
//  ChatViewController.swift
//  Flash Chat IOS26
//
//  Created by 程式猿 on 2021/3/1.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore

class ChatViewController: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var messageTextfield: UITextField!
    
    let db = Firestore.firestore()
    private var messagesListener: ListenerRegistration?
    
    var messages: [Message] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        title = Constants.appName
        navigationItem.hidesBackButton = true
        tableView.register(UINib(nibName: Constants.cellNibName, bundle: nil), forCellReuseIdentifier: Constants.cellIdentifier)
        loadMessages()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        messagesListener?.remove()
    }
    
    func loadMessages() {
        messagesListener?.remove()
        messagesListener = db.collection(Constants.FStore.collectionName)
            .order(by: Constants.FStore.dateField)
            .addSnapshotListener { [weak self] querySnapshot, error in
                guard let self = self else { return }
                
                if let error = error {
                    print("Failed to load messages: \(error.localizedDescription)")
                    return
                }
                
                guard let documents = querySnapshot?.documents else { return }
                
                var newMessages: [Message] = []
                
                for document in documents {
                    let data = document.data()
                    if let body = data[Constants.FStore.bodyField] as? String,
                       let sender = data[Constants.FStore.senderField] as? String {
                        newMessages.append(Message(sender: sender, body: body))
                    }
                }
                
                self.messages = newMessages
                DispatchQueue.main.async {
                    self.tableView.reloadData()
                    if !self.messages.isEmpty {
                        let indexPath = IndexPath(row: self.messages.count - 1, section: 0)
                        self.tableView.scrollToRow(at: indexPath, at: .bottom, animated: true)
                    }
                }
            }
    }
    
    @IBAction func sendPressed(_ sender: UIButton) {
        guard
            let messageSender = Auth.auth().currentUser?.email,
            let rawBody = messageTextfield.text?.trimmingCharacters(in: .whitespacesAndNewlines),
            !rawBody.isEmpty
        else { return }
        
        db.collection(Constants.FStore.collectionName).addDocument(
            data: [
                Constants.FStore.senderField: messageSender,
                Constants.FStore.bodyField: rawBody,
                Constants.FStore.dateField: Date().timeIntervalSince1970
            ]
        ) { [weak self] error in
            if let error = error {
                print("Failed to send message: \(error.localizedDescription)")
                return
            }
            
            DispatchQueue.main.async {
                self?.messageTextfield.text = ""
            }
        }
    }
    
    @IBAction func logOutPressed(_ sender: UIBarButtonItem) {
        let firebaseAuth = Auth.auth()
        do {
            try firebaseAuth.signOut()
            navigationController?.popToRootViewController(animated: true)
        } catch let signOutError as NSError {
            print ("Error signing out: %@", signOutError)
        }
        
    }
    
}

extension ChatViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return messages.count
    }
    
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let message = messages[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: Constants.cellIdentifier, for: indexPath) as! MessageCell
        cell.lable?.text = message.body
        if message.sender == Auth.auth().currentUser?.email {
            cell.leftImageView.isHidden = true
            cell.rightImageView.isHidden = false
            cell.messageBubble.backgroundColor = UIColor(named: Constants.BrandColors.lightPurple)
            cell.lable.textColor = UIColor(named: Constants.BrandColors.purple)
        }
        
        else {
            cell.leftImageView.isHidden = false
            cell.rightImageView.isHidden = true
            cell.messageBubble.backgroundColor = UIColor(named: Constants.BrandColors.purple)
            cell.lable.textColor = UIColor(named: Constants.BrandColors.lightPurple)
        }
        
        return cell
    }
    
}
