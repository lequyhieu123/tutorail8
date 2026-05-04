//
//  DetailViewController.swift
//  tutorail8
//

import UIKit
import FirebaseFirestore

class DetailViewController: UIViewController {

    @IBOutlet var titleLabel: UITextField!
    @IBOutlet var yearLabel: UITextField!
    @IBOutlet var durationLabel: UITextField!

    var movie: Movie?
    var movieIndex: Int?

    override func viewDidLoad()
    {
        super.viewDidLoad()

        if let displayMovie = movie
        {
            self.navigationItem.title = displayMovie.title
            titleLabel.text = displayMovie.title
            yearLabel.text = String(displayMovie.year)
            durationLabel.text = String(displayMovie.duration)
        }
    }

    @IBAction func onSave(_ sender: Any)
    {
        (sender as! UIBarButtonItem).title = "Loading..."

        let db = Firestore.firestore()

        movie!.title = titleLabel.text!
        movie!.year = Int32(yearLabel.text!)!
        movie!.duration = Float(durationLabel.text!)!

        do
        {
            try db.collection("movies").document(movie!.documentID!).setData(from: movie!) { err in
                if let err = err {
                    print("Error updating document: \(err)")
                } else {
                    print("Document successfully updated")
                    self.performSegue(withIdentifier: "saveSegue", sender: sender)
                }
            }
        } catch {
            print("Error updating document \(error)")
        }
    }
}
