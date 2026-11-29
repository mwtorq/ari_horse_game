import SceneKit
import UIKit

/// Soft HT FlourSack accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFlourSackLook3D {

    static func applyAll(on root: SCNNode) {
        addFlourBody(on: root)
        addFlourTie(on: root)
        addFlourLabel(on: root)
        addFlourSpill(on: root)
        addFlourScoop(on: root)
        addFlourStacks(on: root)
        addFlourPallet(on: root)
        addFlourDust(on: root)
        addFlourTwine(on: root)
        addFlourCloth(on: root)
        addFlourBase(on: root)
        addFlourShadow(on: root)
        polishFlourSackMaterials(on: root)
    }

    private static func addFlourBody(on root: SCNNode) {
        if root.childNode(withName: "htFlourBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlourBody"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.flourSackBody()
        b.position = SCNVector3(p.x + 1.2, 0.28, p.z + 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addFlourTie(on root: SCNNode) {
        if root.childNode(withName: "htFlourTie", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlourTie"
        let p = WorldCoords3D.place(.barn)
        let t = GeometryKit3D.flourSackTie()
        t.position = SCNVector3(p.x + 1.2, 0.5, p.z + 0.6)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addFlourLabel(on root: SCNNode) {
        if root.childNode(withName: "htFlourLabel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlourLabel"
        let p = WorldCoords3D.place(.barn)
        let lab = GeometryKit3D.flourSackLabel()
        lab.position = SCNVector3(p.x + 1.2, 0.3, p.z + 0.75)
        group.addChildNode(lab)
        root.addChildNode(group)
    }

    private static func addFlourSpill(on root: SCNNode) {
        if root.childNode(withName: "htFlourSpill", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlourSpill"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let s = GeometryKit3D.flourSackSpill(index: i)
            s.position = SCNVector3(p.x + 1.0 + Float(i) * 0.1, 0.06, p.z + 0.5)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addFlourScoop(on root: SCNNode) {
        if root.childNode(withName: "htFlourScoop", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlourScoop"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.flourSackScoop()
        s.position = SCNVector3(p.x + 1.45, 0.2, p.z + 0.55)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addFlourStacks(on root: SCNNode) {
        if root.childNode(withName: "htFlourStacks", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlourStacks"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let s = GeometryKit3D.flourSackStack(index: i)
            s.position = SCNVector3(p.x + 0.85 + Float(i) * 0.35, 0.22, p.z + 0.35)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addFlourPallet(on root: SCNNode) {
        if root.childNode(withName: "htFlourPallet", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlourPallet"
        let p = WorldCoords3D.place(.barn)
        let p2 = GeometryKit3D.flourSackPallet()
        p2.position = SCNVector3(p.x + 1.1, 0.05, p.z + 0.5)
        group.addChildNode(p2)
        root.addChildNode(group)
    }

    private static func addFlourDust(on root: SCNNode) {
        if root.childNode(withName: "htFlourDust", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlourDust"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let d = GeometryKit3D.flourSackDust(index: i)
            d.position = SCNVector3(p.x + 1.15 + Float(i) * 0.08, 0.55 + Float(i) * 0.04, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }

    private static func addFlourTwine(on root: SCNNode) {
        if root.childNode(withName: "htFlourTwine", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlourTwine"
        let p = WorldCoords3D.place(.barn)
        let t = GeometryKit3D.flourSackTwine()
        t.position = SCNVector3(p.x + 1.35, 0.35, p.z + 0.7)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addFlourCloth(on root: SCNNode) {
        if root.childNode(withName: "htFlourCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlourCloth"
        let p = WorldCoords3D.place(.barn)
        let c = GeometryKit3D.flourSackCloth()
        c.position = SCNVector3(p.x + 1.1, 0.08, p.z + 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addFlourBase(on root: SCNNode) {
        if root.childNode(withName: "htFlourBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlourBase"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.flourSackBase()
        b.position = SCNVector3(p.x + 1.1, 0.01, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addFlourShadow(on root: SCNNode) {
        if root.childNode(withName: "htFlourShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFlourShadow"
        let p = WorldCoords3D.place(.barn)
        let sh = GeometryKit3D.flourSackShadow()
        sh.position = SCNVector3(p.x + 1.1, 0.005, p.z + 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishFlourSackMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
