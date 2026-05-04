//
//  ViewController 2.swift
//  tutorail8
//
//  Created by Trà My Dương on 4/5/2026.
//


//
//  ViewController.swift
//  tutorail8
//

import UIKit
import FirebaseCore
import FirebaseFirestore

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        let db = Firestore.firestore()
        print("\nINITIALIZED FIRESTORE APP \(db.app.name)\n")

        let movieCollection = db.collection("movies")

        /*
        // Run this once only if you want to add a test movie.
        // After running once, comment it out again.
        let matrix = Movie(title: "The Matrix", year: 1999, duration: 150)

        do {
            try movieCollection.addDocument(from: matrix, completion: { err in
                if let err = err {
                    print("Error adding document: \(err)")
                } else {
                    print("Successfully created movie")
                }
            })
        } catch let error {
            print("Error writing movie to Firestore: \(error)")
        }
        */

        movieCollection.getDocuments { result, err in
            if let err = err {
                print("Error getting documents: \(err)")
            } else {
                for document in result!.documents {
                    let conversionResult = Result {
                        try document.data(as: Movie.self)
                    }

                    switch conversionResult {
                    case .success(let movie):
                        print("Movie: \(movie)")

                    case .failure(let error):
                        print("Error decoding movie: \(error)")
                    }
                }
            }
        }
    }
}
