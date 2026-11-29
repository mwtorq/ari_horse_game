import SceneKit
import UIKit

/// Soft HT SoftPadlockHaspsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPadlockHaspsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCOKBlooms(on: root)
        addCOKStems(on: root)
        addCOKLeaves(on: root)
        addCOKBees(on: root)
        addCOKDew(on: root)
        addCOKGrass(on: root)
        addCOKButterfly(on: root)
        addCOKStone(on: root)
        addCOKSoil(on: root)
        addCOKCloth(on: root)
        addCOKBase(on: root)
        addCOKShadow(on: root)
        polishSoftPadlockHaspsMossCrestMaterials(on: root)
    }

    private static func addCOKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCOKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPadlockHaspsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOKStems(on root: SCNNode) {
        if root.childNode(withName: "htCOKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPadlockHaspsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCOKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPadlockHaspsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCOKBees(on root: SCNNode) {
        if root.childNode(withName: "htCOKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPadlockHaspsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOKDew(on root: SCNNode) {
        if root.childNode(withName: "htCOKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPadlockHaspsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCOKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCOKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPadlockHaspsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCOKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCOKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPadlockHaspsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOKStone(on root: SCNNode) {
        if root.childNode(withName: "htCOKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPadlockHaspsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCOKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPadlockHaspsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCOKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPadlockHaspsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOKBase(on root: SCNNode) {
        if root.childNode(withName: "htCOKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPadlockHaspsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCOKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPadlockHaspsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPadlockHaspsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
