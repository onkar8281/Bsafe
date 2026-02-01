import UIKit
import CoreLocation
import AVFoundation
import UserNotifications
import CoreMotion

class PermissionViewController: UIViewController, CLLocationManagerDelegate {

    // MARK: - Properties
    let locationManager = CLLocationManager()
    let motionManager = CMMotionActivityManager()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        locationManager.delegate = self
    }

    // MARK: - Location Permission
    func requestLocationPermission() {
        locationManager.requestAlwaysAuthorization()
    }

    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        let status = manager.authorizationStatus

        switch status {
        case .authorizedAlways:
            print("Location permission: authorized always")
        case .authorizedWhenInUse:
            print("Location permission: authorized when in use")
        case .denied:
            print("Location permission: denied")
        case .restricted:
            print("Location permission: restricted")
        case .notDetermined:
            print("Location permission: not determined")
        @unknown default:
            break
        }
    }

    // MARK: - Microphone Permission
    func requestMicrophonePermission() {
        if #available(iOS 17.0, *) {
            AVAudioApplication.requestRecordPermission { granted in
                print("Mic permission: \(granted)")
            }
        } else {
            AVAudioSession.sharedInstance().requestRecordPermission { granted in
                print("Mic permission: \(granted)")
            }
        }
    }

    // MARK: - Notification Permission
    func requestNotificationPermission() {
        UNUserNotificationCenter.current().requestAuthorization(
            options: [.alert, .sound]
        ) { granted, _ in
            print("Notification permission: \(granted)")
        }
    }

    // MARK: - Motion Permission
    func requestMotionPermission() {
        if CMMotionActivityManager.isActivityAvailable() {
            motionManager.queryActivityStarting(
                from: Date(),
                to: Date(),
                to: OperationQueue.main
            ) { _, _ in
                print("Motion permission requested")
            }
        }
    }

    func checkMotionStatus() {
        let status = CMMotionActivityManager.authorizationStatus()
        if status == .authorized {
            print("Motion permission: authorized")
        } else {
            print("Motion permission: not authorized")
        }
    }

    
    @IBAction func enablePermissionsTapped(_ sender: UIButton) {
        print("Enable permissions tapped")

                requestLocationPermission()
                requestMicrophonePermission()
                requestNotificationPermission()
                requestMotionPermission()

                checkMotionStatus()
    }
}
