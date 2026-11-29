import SceneKit
import UIKit

/// Soft HT AppleCrate accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesAppleCrateLook3D {

    static func applyAll(on root: SCNNode) {
        addAppleBox(on: root)
        addAppleFruit(on: root)
        addAppleLeaves(on: root)
        addAppleStem(on: root)
        addAppleLid(on: root)
        addAppleLabel(on: root)
        addAppleScale(on: root)
        addAppleBasket(on: root)
        addAppleLadder(on: root)
        addAppleCloth(on: root)
        addAppleBase(on: root)
        addAppleShadow(on: root)
        polishAppleCrateMaterials(on: root)
    }

    private static func addAppleBox(on root: SCNNode) {
        if root.childNode(withName: "htAppleBox", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAppleBox"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.appleCrateBox()
        b.position = SCNVector3(p.x + 1.2, 0.2, p.z - 0.8)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addAppleFruit(on root: SCNNode) {
        if root.childNode(withName: "htAppleFruit", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAppleFruit"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let a = GeometryKit3D.appleCrateApple(index: i)
            a.position = SCNVector3(p.x + 1.0 + Float(i % 4) * 0.12, 0.45 + Float(i / 4) * 0.12, p.z - 0.8)
            group.addChildNode(a)
        }
        root.addChildNode(group)
    }

    private static func addAppleLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAppleLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAppleLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let l = GeometryKit3D.appleCrateLeaf(index: i)
            l.position = SCNVector3(p.x + 1.05 + Float(i) * 0.12, 0.55, p.z - 0.7)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addAppleStem(on root: SCNNode) {
        if root.childNode(withName: "htAppleStem", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAppleStem"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.appleCrateStem()
        s.position = SCNVector3(p.x + 1.15, 0.55, p.z - 0.8)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addAppleLid(on root: SCNNode) {
        if root.childNode(withName: "htAppleLid", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAppleLid"
        let p = WorldCoords3D.place(.orchard)
        let l = GeometryKit3D.appleCrateLid()
        l.position = SCNVector3(p.x + 1.6, 0.35, p.z - 0.6)
        l.eulerAngles.x = -0.5
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addAppleLabel(on root: SCNNode) {
        if root.childNode(withName: "htAppleLabel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAppleLabel"
        let p = WorldCoords3D.place(.orchard)
        let lab = GeometryKit3D.appleCrateLabel()
        lab.position = SCNVector3(p.x + 1.2, 0.35, p.z - 0.55)
        group.addChildNode(lab)
        root.addChildNode(group)
    }

    private static func addAppleScale(on root: SCNNode) {
        if root.childNode(withName: "htAppleScale", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAppleScale"
        let p = WorldCoords3D.place(.orchard)
        let sc = GeometryKit3D.appleCrateScale()
        sc.position = SCNVector3(p.x + 1.7, 0.1, p.z - 0.9)
        group.addChildNode(sc)
        root.addChildNode(group)
    }

    private static func addAppleBasket(on root: SCNNode) {
        if root.childNode(withName: "htAppleBasket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAppleBasket"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.appleCrateBasket()
        b.position = SCNVector3(p.x + 0.7, 0.12, p.z - 0.7)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addAppleLadder(on root: SCNNode) {
        if root.childNode(withName: "htAppleLadder", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAppleLadder"
        let p = WorldCoords3D.place(.orchard)
        let l = GeometryKit3D.appleCrateLadder()
        l.position = SCNVector3(p.x + 1.9, 0.5, p.z - 0.8)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addAppleCloth(on root: SCNNode) {
        if root.childNode(withName: "htAppleCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAppleCloth"
        let p = WorldCoords3D.place(.orchard)
        let c = GeometryKit3D.appleCrateCloth()
        c.position = SCNVector3(p.x + 1.2, 0.42, p.z - 0.9)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addAppleBase(on root: SCNNode) {
        if root.childNode(withName: "htAppleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAppleBase"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.appleCrateBase()
        b.position = SCNVector3(p.x + 1.2, 0.01, p.z - 0.8)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addAppleShadow(on root: SCNNode) {
        if root.childNode(withName: "htAppleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAppleShadow"
        let p = WorldCoords3D.place(.orchard)
        let sh = GeometryKit3D.appleCrateShadow()
        sh.position = SCNVector3(p.x + 1.2, 0.005, p.z - 0.8)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishAppleCrateMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
