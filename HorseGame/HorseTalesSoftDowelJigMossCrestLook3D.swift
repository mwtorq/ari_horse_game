import SceneKit
import UIKit

/// Soft HT SoftDowelJigMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDowelJigMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDFKBlooms(on: root)
        addDFKStems(on: root)
        addDFKLeaves(on: root)
        addDFKBees(on: root)
        addDFKDew(on: root)
        addDFKGrass(on: root)
        addDFKButterfly(on: root)
        addDFKStone(on: root)
        addDFKSoil(on: root)
        addDFKCloth(on: root)
        addDFKBase(on: root)
        addDFKShadow(on: root)
        polishSoftDowelJigMossCrestMaterials(on: root)
    }

    private static func addDFKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDFKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDowelJigMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFKStems(on root: SCNNode) {
        if root.childNode(withName: "htDFKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDowelJigMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDFKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDowelJigMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDFKBees(on root: SCNNode) {
        if root.childNode(withName: "htDFKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDowelJigMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFKDew(on root: SCNNode) {
        if root.childNode(withName: "htDFKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDowelJigMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDFKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDFKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDowelJigMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDFKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDFKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDowelJigMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDFKStone(on root: SCNNode) {
        if root.childNode(withName: "htDFKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDowelJigMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDFKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDFKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDowelJigMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDFKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDowelJigMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFKBase(on root: SCNNode) {
        if root.childNode(withName: "htDFKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDowelJigMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDFKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDFKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDFKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softDowelJigMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDowelJigMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
