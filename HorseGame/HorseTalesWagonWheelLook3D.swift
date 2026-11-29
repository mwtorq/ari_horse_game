import SceneKit
import UIKit

/// Soft HT wagon wheel accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesWagonWheelLook3D {

    static func applyAll(on root: SCNNode) {
        addWheel(on: root)
        addHub(on: root)
        addSpokes(on: root)
        addRim(on: root)
        addLean(on: root)
        addAxle(on: root)
        addHay(on: root)
        addTools(on: root)
        addFence(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishWagonWheelMaterials(on: root)
    }

    private static func addWheel(on root: SCNNode) {
        if root.childNode(withName: "htWheelMain", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelMain"
        let p = WorldCoords3D.place(.markEquipment)
        let w = GeometryKit3D.wagonWheelRim()
        w.position = SCNVector3(p.x + 2.0, 0.55, p.z + 1.5)
        w.eulerAngles.y = .pi / 2
        group.addChildNode(w); root.addChildNode(group)
    }

    private static func addHub(on root: SCNNode) {
        if root.childNode(withName: "htWheelHub", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelHub"
        let p = WorldCoords3D.place(.markEquipment)
        let h = GeometryKit3D.wagonWheelHub()
        h.position = SCNVector3(p.x + 2.0, 0.55, p.z + 1.5)
        group.addChildNode(h); root.addChildNode(group)
    }

    private static func addSpokes(on root: SCNNode) {
        if root.childNode(withName: "htWheelSpokes", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelSpokes"
        let p = WorldCoords3D.place(.markEquipment)
        for i in 0..<8 {
            let s = GeometryKit3D.wagonWheelSpoke(index: i)
            s.position = SCNVector3(p.x + 2.0, 0.55, p.z + 1.5)
            s.eulerAngles.z = Float(i) * (.pi / 4)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addRim(on root: SCNNode) {
        if root.childNode(withName: "htWheelIron", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelIron"
        let p = WorldCoords3D.place(.markEquipment)
        let r = GeometryKit3D.wagonWheelIron()
        r.position = SCNVector3(p.x + 2.0, 0.55, p.z + 1.5)
        r.eulerAngles.y = .pi / 2
        group.addChildNode(r); root.addChildNode(group)
    }

    private static func addLean(on root: SCNNode) {
        if root.childNode(withName: "htWheelLean", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelLean"
        let p = WorldCoords3D.place(.markEquipment)
        let lean = GeometryKit3D.wagonWheelLean()
        lean.position = SCNVector3(p.x + 2.4, 0, p.z + 1.5)
        group.addChildNode(lean); root.addChildNode(group)
    }

    private static func addAxle(on root: SCNNode) {
        if root.childNode(withName: "htWheelAxle", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelAxle"
        let p = WorldCoords3D.place(.markEquipment)
        let a = GeometryKit3D.wagonWheelAxle()
        a.position = SCNVector3(p.x + 1.6, 0.1, p.z + 1.5)
        group.addChildNode(a); root.addChildNode(group)
    }

    private static func addHay(on root: SCNNode) {
        if root.childNode(withName: "htWheelHay", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelHay"
        let p = WorldCoords3D.place(.markEquipment)
        let h = GeometryKit3D.wagonWheelHay()
        h.position = SCNVector3(p.x + 1.5, 0, p.z + 1.8)
        group.addChildNode(h); root.addChildNode(group)
    }

    private static func addTools(on root: SCNNode) {
        if root.childNode(withName: "htWheelTools", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelTools"
        let p = WorldCoords3D.place(.markEquipment)
        for i in 0..<2 {
            let t = GeometryKit3D.wagonWheelTool(index: i)
            t.position = SCNVector3(p.x + 2.3 + Float(i) * 0.2, 0.05, p.z + 1.8)
            group.addChildNode(t)
        }
        root.addChildNode(group)
    }

    private static func addFence(on root: SCNNode) {
        if root.childNode(withName: "htWheelFence", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelFence"
        let p = WorldCoords3D.place(.markEquipment)
        for i in 0..<3 {
            let f = GeometryKit3D.wagonWheelFence(index: i)
            f.position = SCNVector3(p.x + 1.5 + Float(i) * 0.45, 0, p.z + 2.2)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htWheelPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelPath"
        let p = WorldCoords3D.place(.markEquipment)
        for i in 0..<3 {
            let s = GeometryKit3D.wagonWheelPath(index: i)
            s.position = SCNVector3(p.x + 1.6 + Float(i) * 0.4, 0, p.z + 1.1)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htWheelBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelBase"
        let p = WorldCoords3D.place(.markEquipment)
        let b = GeometryKit3D.wagonWheelBase()
        b.position = SCNVector3(p.x + 2.0, 0, p.z + 1.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htWheelShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWheelShadow"
        let p = WorldCoords3D.place(.markEquipment)
        let s = GeometryKit3D.wagonWheelShadow()
        s.position = SCNVector3(p.x + 2.0, 0.01, p.z + 1.5)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishWagonWheelMaterials(on root: SCNNode) {
        let prefixes = ["htWheel"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.9 }
                mat.metalness.contents = 0.05
            }
        }
    }
}
