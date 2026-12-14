//
//  CookingModeViewController.swift
//  CocktailGuide
//
//  Created by Адель Кикбай on 14.12.2026.
//

import UIKit
import Kingfisher

class CookingModeViewController: UIViewController {

    // MARK: - Outlets
    @IBOutlet private weak var progressView: UIProgressView!
    @IBOutlet private weak var stepNumberLabel: UILabel!
    @IBOutlet private weak var instructionLabel: UILabel!
    @IBOutlet private weak var timerStackView: UIStackView!
    @IBOutlet private weak var timerLabel: UILabel!
    @IBOutlet private weak var previousButton: UIButton!
    @IBOutlet private weak var nextButton: UIButton!
    @IBOutlet private weak var stepImageView: UIImageView!

    // MARK: - Properties
    var cocktail: Cocktail?
    private let stepBuilder = StepBuilder()
    private var steps: [CookingStep] = []
    private var currentIndex = 0
    private var timer: Timer?
    private var secondsLeft = 0

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        guard let cocktail = cocktail else { return }
        steps = stepBuilder.buildSteps(for: cocktail)
        showStep()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        stopTimer()
    }
   
    // MARK: - Steps
    private func showStep() {
        stopTimer()

        let step = steps[currentIndex]
        let stepNumber = currentIndex + 1

        title = "Step \(stepNumber) of \(steps.count)"
        stepNumberLabel.text = "STEP \(stepNumber)"
        instructionLabel.text = step.instruction
        
        let placeholder = UIImage(systemName: "wineglass")
        if let urlString = step.imageURL, let url = URL(string: urlString) {
            stepImageView.kf.setImage(with: url, placeholder: placeholder)
        } else {
            stepImageView.image = placeholder
        }
        
        progressView.progress = Float(stepNumber) / Float(steps.count)

        previousButton.isEnabled = currentIndex > 0

        if currentIndex == steps.count - 1 {
            nextButton.setTitle("Finish", for: .normal)
        } else {
            nextButton.setTitle("Next Step", for: .normal)
        }

        if let seconds = step.timerSeconds {
            timerStackView.isHidden = false
            secondsLeft = seconds
            updateTimerLabel()
        } else {
            timerStackView.isHidden = true
        }
    }

    private func showFinishAlert() {
        let alert = UIAlertController(title: "Done!", message: "Enjoy your drink! 🍸", preferredStyle: .alert)
        let okAction = UIAlertAction(title: "OK", style: .default) { _ in
            self.navigationController?.popViewController(animated: true)
        }
        alert.addAction(okAction)
        present(alert, animated: true)
    }

    // MARK: - Timer
    private func updateTimerLabel() {
        let minutes = secondsLeft / 60
        let seconds = secondsLeft % 60
        timerLabel.text = String(format: "%02d:%02d", minutes, seconds)
    }

    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }

    @objc private func timerTick() {
        secondsLeft -= 1
        updateTimerLabel()

        if secondsLeft <= 0 {
            stopTimer()
            timerLabel.text = "Done!"
        }
    }

    // MARK: - Actions
    @IBAction private func previousButtonTapped(_ sender: UIButton) {
        if currentIndex > 0 {
            currentIndex -= 1
            showStep()
        }
    }

    @IBAction private func nextButtonTapped(_ sender: UIButton) {
        if currentIndex < steps.count - 1 {
            currentIndex += 1
            showStep()
        } else {
            showFinishAlert()
        }
    }

    @IBAction private func startTimerTapped(_ sender: UIButton) {
        if timer != nil || secondsLeft <= 0 {
            return
        }
        timer = Timer.scheduledTimer(timeInterval: 1,
                                     target: self,
                                     selector: #selector(timerTick),
                                     userInfo: nil,
                                     repeats: true)
    }

    @IBAction private func resetTimerTapped(_ sender: UIButton) {
        stopTimer()
        secondsLeft = steps[currentIndex].timerSeconds ?? 0
        updateTimerLabel()
    }
}
