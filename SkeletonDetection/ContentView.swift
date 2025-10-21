import SwiftUI

struct ContentView: View {
    @StateObject private var cameraManager = CameraManager()
    @StateObject private var poseDetectionService = PoseDetectionService()
    
    @State private var viewSize: CGSize = .zero
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Camera feed
                CameraView(pixelBuffer: cameraManager.frame)
                    .edgesIgnoringSafeArea(.all)
                
                // Skeleton overlay
                if !poseDetectionService.detectedPoses.isEmpty {
                    ForEach(poseDetectionService.detectedPoses.indices, id: \.self) { index in
                        let observation = poseDetectionService.detectedPoses[index]
                        let bones = observation.getBones(in: geometry.size)
                        let joints = observation.getAllJoints(in: geometry.size)
                        
                        SkeletonOverlayView(bones: bones, joints: joints)
                    }
                }
                
                // Error message
                if let error = cameraManager.error ?? poseDetectionService.error {
                    VStack {
                        Spacer()
                        Text(error.localizedDescription)
                            .foregroundColor(.white)
                            .padding()
                            .background(Color.red.opacity(0.8))
                            .cornerRadius(10)
                            .padding()
                    }
                }
                
                // UI Controls
                VStack {
                    HStack {
                        Text("Skeleton Detector")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding()
                            .background(Color.black.opacity(0.5))
                            .cornerRadius(10)
                        Spacer()
                    }
                    .padding()
                    
                    Spacer()
                    
                    // Info panel
                    if !poseDetectionService.detectedPoses.isEmpty {
                        HStack {
                            Image(systemName: "figure.walk")
                                .foregroundColor(.green)
                            Text("\(poseDetectionService.detectedPoses.count) person(s) detected")
                                .foregroundColor(.white)
                        }
                        .padding()
                        .background(Color.black.opacity(0.5))
                        .cornerRadius(10)
                        .padding(.bottom, 40)
                    }
                }
            }
            .onAppear {
                viewSize = geometry.size
                cameraManager.checkPermissions()
                cameraManager.startSession()
            }
            .onDisappear {
                cameraManager.stopSession()
            }
            .onChange(of: cameraManager.frame) { newFrame in
                if let frame = newFrame {
                    poseDetectionService.detectPose(in: frame)
                }
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}

