import SceneKit
import UIKit

/// Soft HT SoftTorqueWrenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTorqueWrenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVKBlooms(on: root)
        addCVKStems(on: root)
        addCVKLeaves(on: root)
        addCVKBees(on: root)
        addCVKDew(on: root)
        addCVKGrass(on: root)
        addCVKButterfly(on: root)
        addCVKStone(on: root)
        addCVKSoil(on: root)
        addCVKCloth(on: root)
        addCVKBase(on: root)
        addCVKShadow(on: root)
        polishSoftTorqueWrenchMossCrestMaterials(on: root)
    }

    private static func addCVKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVKBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTorqueWrenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVKStems(on root: SCNNode) {
        if root.childNode(withName: "htCVKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVKStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTorqueWrenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVKLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTorqueWrenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVKBees(on root: SCNNode) {
        if root.childNode(withName: "htCVKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVKBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTorqueWrenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVKDew(on root: SCNNode) {
        if root.childNode(withName: "htCVKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVKDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTorqueWrenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVKGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVKGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTorqueWrenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVKButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTorqueWrenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVKStone(on root: SCNNode) {
        if root.childNode(withName: "htCVKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVKStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTorqueWrenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVKSoil(on root: SCNNode) {
        if root.childNode(withName: "htCVKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVKSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTorqueWrenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVKCloth(on root: SCNNode) {
        if root.childNode(withName: "htCVKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVKCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTorqueWrenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVKBase(on root: SCNNode) {
        if root.childNode(withName: "htCVKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVKBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTorqueWrenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVKShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVKShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTorqueWrenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTorqueWrenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
