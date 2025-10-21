import Vision
import AVFoundation
import UIKit

class PoseDetectionService: ObservableObject {
    @Published var detectedPoses: [VNHumanBodyPoseObservation] = []
    @Published var error: Error?
    
    private var sequenceHandler = VNSequenceRequestHandler()
    
    func detectPose(in pixelBuffer: CVPixelBuffer) {
        let request = VNDetectHumanBodyPoseRequest { [weak self] request, error in
            if let error = error {
                DispatchQueue.main.async {
                    self?.error = error
                }
                return
            }
            
            guard let observations = request.results as? [VNHumanBodyPoseObservation] else {
                return
            }
            
            DispatchQueue.main.async {
                self?.detectedPoses = observations
            }
        }
        
        do {
            try sequenceHandler.perform([request], on: pixelBuffer)
        } catch {
            DispatchQueue.main.async {
                self.error = error
            }
        }
    }
}

// MARK: - Skeleton Joint Model
struct SkeletonJoint: Identifiable {
    let id = UUID()
    let name: String
    let point: CGPoint
    let confidence: Float
}

struct SkeletonBone: Identifiable {
    let id = UUID()
    let startJoint: SkeletonJoint
    let endJoint: SkeletonJoint
}

// MARK: - Helper to convert Vision coordinates to view coordinates
extension VNHumanBodyPoseObservation {
    func getAllJoints(in viewSize: CGSize) -> [SkeletonJoint] {
        var joints: [SkeletonJoint] = []
        
        let allJointNames: [VNHumanBodyPoseObservation.JointName] = [
            .nose,
            .leftEye, .rightEye,
            .leftEar, .rightEar,
            .leftShoulder, .rightShoulder,
            .leftElbow, .rightElbow,
            .leftWrist, .rightWrist,
            .leftHip, .rightHip,
            .leftKnee, .rightKnee,
            .leftAnkle, .rightAnkle,
            .neck,
            .root
        ]
        
        for jointName in allJointNames {
            if let recognizedPoint = try? recognizedPoint(jointName),
               recognizedPoint.confidence > 0.1 {
                let point = convertPoint(recognizedPoint.location, to: viewSize)
                joints.append(SkeletonJoint(
                    name: jointName.rawValue.rawValue,
                    point: point,
                    confidence: recognizedPoint.confidence
                ))
            }
        }
        
        return joints
    }
    
    func getBones(in viewSize: CGSize) -> [SkeletonBone] {
        var bones: [SkeletonBone] = []
        
        // Define bone connections
        let boneConnections: [(VNHumanBodyPoseObservation.JointName, VNHumanBodyPoseObservation.JointName)] = [
            // Head
            (.nose, .neck),
            (.leftEye, .nose),
            (.rightEye, .nose),
            (.leftEar, .leftEye),
            (.rightEar, .rightEye),
            
            // Torso
            (.neck, .leftShoulder),
            (.neck, .rightShoulder),
            (.leftShoulder, .leftHip),
            (.rightShoulder, .rightHip),
            (.leftHip, .rightHip),
            
            // Left arm
            (.leftShoulder, .leftElbow),
            (.leftElbow, .leftWrist),
            
            // Right arm
            (.rightShoulder, .rightElbow),
            (.rightElbow, .rightWrist),
            
            // Left leg
            (.leftHip, .leftKnee),
            (.leftKnee, .leftAnkle),
            
            // Right leg
            (.rightHip, .rightKnee),
            (.rightKnee, .rightAnkle)
        ]
        
        for (startJointName, endJointName) in boneConnections {
            if let startPoint = try? recognizedPoint(startJointName),
               let endPoint = try? recognizedPoint(endJointName),
               startPoint.confidence > 0.1,
               endPoint.confidence > 0.1 {
                
                let start = convertPoint(startPoint.location, to: viewSize)
                let end = convertPoint(endPoint.location, to: viewSize)
                
                let startJoint = SkeletonJoint(
                    name: startJointName.rawValue.rawValue,
                    point: start,
                    confidence: startPoint.confidence
                )
                
                let endJoint = SkeletonJoint(
                    name: endJointName.rawValue.rawValue,
                    point: end,
                    confidence: endPoint.confidence
                )
                
                bones.append(SkeletonBone(startJoint: startJoint, endJoint: endJoint))
            }
        }
        
        return bones
    }
    
    private func convertPoint(_ point: CGPoint, to viewSize: CGSize) -> CGPoint {
        // Vision coordinates are normalized with origin at bottom-left
        // Convert to view coordinates with origin at top-left
        return CGPoint(
            x: point.x * viewSize.width,
            y: (1 - point.y) * viewSize.height
        )
    }
}
