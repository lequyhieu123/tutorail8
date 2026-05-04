//
//  MovieUITableViewController.swift
//  tutorail8
//

import UIKit
import FirebaseFirestore

class MovieUITableViewController: UITableViewController {

    var movies = [Movie]()

    override func viewDidLoad()
    {
        super.viewDidLoad()

        let db = Firestore.firestore()
        let movieCollection = db.collection("movies")

        movieCollection.getDocuments() { (result, err) in
            if let err = err
            {
                print("Error getting documents: \(err)")
            }
            else
            {
                for document in result!.documents
                {
                    let conversionResult = Result
                    {
                        try document.data(as: Movie.self)
                    }

                    switch conversionResult
                    {
                    case .success(let movie):
                        print("Movie: \(movie)")
                        self.movies.append(movie)

                    case .failure(let error):
                        print("Error decoding movie: \(error)")
                    }
                }

                self.tableView.reloadData()
            }
        }
    }

    override func numberOfSections(in tableView: UITableView) -> Int
    {
        return 1
    }

    override func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int
    {
        return movies.count
    }

    override func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell
    {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: "MovieUITableViewCell",
            for: indexPath
        )

        let movie = movies[indexPath.row]

        if let movieCell = cell as? MovieUITableViewCell
        {
            movieCell.titleLabel.text = movie.title
            movieCell.subTitleLabel.text = String(movie.year)
        }

        return cell
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?)
    {
        super.prepare(for: segue, sender: sender)

        if segue.identifier == "ShowMovieDetailSegue"
        {
            guard let detailViewController = segue.destination as? DetailViewController else
            {
                fatalError("Unexpected destination: \(segue.destination)")
            }

            guard let selectedMovieCell = sender as? MovieUITableViewCell else
            {
                fatalError("Unexpected sender: \(String(describing: sender))")
            }

            guard let indexPath = tableView.indexPath(for: selectedMovieCell) else
            {
                fatalError("The selected cell is not being displayed by the table")
            }

            let selectedMovie = movies[indexPath.row]

            detailViewController.movie = selectedMovie
            detailViewController.movieIndex = indexPath.row
        }
    }

    @IBAction func unwindToMovieList(sender: UIStoryboardSegue)
    {
        if let detailScreen = sender.source as? DetailViewController
        {
            movies[detailScreen.movieIndex!] = detailScreen.movie!
            tableView.reloadData()
        }
    }

    @IBAction func unwindToMovieListWithCancel(sender: UIStoryboardSegue)
    {
        print("cancelled")
    }
}
