import SwiftUI

struct SkeletonOverlayView: View {
    let bones: [SkeletonBone]
    let joints: [SkeletonJoint]
    
    // Backward-compatible cyan color
    private var compatibleCyan: Color {
        if #available(iOS 15.0, *) {
            return .cyan
        } else {
            // Approximate cyan for earlier iOS
            return Color(red: 0.0, green: 1.0, blue: 1.0)
        }
    }
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Draw bones
                ForEach(bones) { bone in
                    Path { path in
                        path.move(to: bone.startJoint.point)
                        path.addLine(to: bone.endJoint.point)
                    }
                    .stroke(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                compatibleCyan.opacity(Double(bone.startJoint.confidence)),
                                compatibleCyan.opacity(Double(bone.endJoint.confidence))
                            ]),
                            startPoint: .leading,
                            endPoint: .trailing
                        ),
                        lineWidth: 3
                    )
                }
                
                // Draw joints
                ForEach(joints) { joint in
                    Circle()
                        .fill(Color.green.opacity(Double(joint.confidence)))
                        .frame(width: 8, height: 8)
                        .position(joint.point)
                }
            }
        }
    }
}

struct SkeletonOverlayView_Previews: PreviewProvider {
    static var previews: some View {
        SkeletonOverlayView(bones: [], joints: [])
    }
}
