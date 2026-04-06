//
//  ViewController.swift
//  HossamAbdelazizA4BillKit
//
//  Created by Hossam Abdelaziz on 2026-04-05.
//

import UIKit

class ViewController: UIViewController {


    @IBOutlet weak var onPeakTextField: UITextField!
    @IBOutlet weak var offPeakTextField: UITextField!
    @IBOutlet weak var midPeakTextField: UITextField!
    
    @IBOutlet weak var onPeakChargesLabel: UILabel!
    @IBOutlet weak var offPeakChargesLabel: UILabel!
    @IBOutlet weak var midPeakChargesLabel: UILabel!
    @IBOutlet weak var totalConsumptionChargesLabel: UILabel!
    
    @IBOutlet weak var hstLable: UILabel!
    @IBOutlet weak var provincialRebateLable: UILabel!
    @IBOutlet weak var totalRegulatoryChargesLable: UILabel!
    @IBOutlet weak var actualBillAmountLabel: UILabel!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

 
    @IBAction func calculateBillButtonTapped(_ sender: Any) {
        
        let onPeakUsage:Double = Double(onPeakTextField.text ?? "") ?? 0.0
        let offPeakUsage:Double = Double(offPeakTextField.text ?? "") ?? 0.0
        let midPeakUsage:Double = Double(midPeakTextField.text ?? "") ?? 0.0
        
        let onPeakCharge:Double = 0.132 * onPeakUsage
        let offPeakCharge:Double = 0.065 * offPeakUsage
        let midPeakCharge:Double = 0.094 * midPeakUsage
        
        let totalConsumptionCharges:Double = onPeakCharge + offPeakCharge + midPeakCharge
        
        onPeakChargesLabel.text = "On-Peak Charges: $\(String(format: "%.2f", onPeakCharge))"
        offPeakChargesLabel.text = "Off-Peak Charges: $\(String(format: "%.2f", offPeakCharge))"
        midPeakChargesLabel.text = "mid-Peak Charges: $\(String(format: "%.2f", midPeakCharge))"
        totalConsumptionChargesLabel.text = "Total Consumption Charges: $\(String(format: "%.2f", totalConsumptionCharges))"
        
        
        let hstCharges : Double = totalConsumptionCharges * 0.13
        let provincialRebate: Double = totalConsumptionCharges * 0.08
        let totalRegulatoryCharges: Double = hstCharges + provincialRebate
        let actualBillAmount: Double = totalConsumptionCharges + totalRegulatoryCharges
        
        hstLable.text = "HST: $\(String(format: "%.2f", hstCharges))"
        provincialRebateLable.text = "Provincial Rebate: $\(String(format: "%.2f", provincialRebate))"
        totalRegulatoryChargesLable.text = "Total Regulatory Charges: $\(String(format: "%.2f", totalRegulatoryCharges))"
        actualBillAmountLabel.text = "Actual Bill Amount: $\(String(format: "%.2f", actualBillAmount))"
        
        

        
    }

}

