import SceneKit
import UIKit

/// Soft HT SoftTrenchingSpadeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrenchingSpadeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLKBlooms(on: root)
        addDLKStems(on: root)
        addDLKLeaves(on: root)
        addDLKBees(on: root)
        addDLKDew(on: root)
        addDLKGrass(on: root)
        addDLKButterfly(on: root)
        addDLKStone(on: root)
        addDLKSoil(on: root)
        addDLKCloth(on: root)
        addDLKBase(on: root)
        addDLKShadow(on: root)
        polishSoftTrenchingSpadeMossCrestMaterials(on: root)
    }

    private static func addDLKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLKBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrenchingSpadeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLKStems(on root: SCNNode) {
        if root.childNode(withName: "htDLKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLKStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrenchingSpadeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLKLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrenchingSpadeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLKBees(on root: SCNNode) {
        if root.childNode(withName: "htDLKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLKBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrenchingSpadeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLKDew(on root: SCNNode) {
        if root.childNode(withName: "htDLKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLKDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrenchingSpadeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLKGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLKGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrenchingSpadeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLKButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrenchingSpadeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLKStone(on root: SCNNode) {
        if root.childNode(withName: "htDLKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLKStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrenchingSpadeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLKSoil(on root: SCNNode) {
        if root.childNode(withName: "htDLKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLKSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrenchingSpadeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLKCloth(on root: SCNNode) {
        if root.childNode(withName: "htDLKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLKCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrenchingSpadeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLKBase(on root: SCNNode) {
        if root.childNode(withName: "htDLKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLKBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrenchingSpadeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLKShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLKShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrenchingSpadeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrenchingSpadeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
