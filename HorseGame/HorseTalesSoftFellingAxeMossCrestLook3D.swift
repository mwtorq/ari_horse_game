import SceneKit
import UIKit

/// Soft HT SoftFellingAxeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFellingAxeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKQBlooms(on: root)
        addDKQStems(on: root)
        addDKQLeaves(on: root)
        addDKQBees(on: root)
        addDKQDew(on: root)
        addDKQGrass(on: root)
        addDKQButterfly(on: root)
        addDKQStone(on: root)
        addDKQSoil(on: root)
        addDKQCloth(on: root)
        addDKQBase(on: root)
        addDKQShadow(on: root)
        polishSoftFellingAxeMossCrestMaterials(on: root)
    }

    private static func addDKQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFellingAxeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKQStems(on root: SCNNode) {
        if root.childNode(withName: "htDKQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFellingAxeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFellingAxeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKQBees(on root: SCNNode) {
        if root.childNode(withName: "htDKQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFellingAxeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKQDew(on root: SCNNode) {
        if root.childNode(withName: "htDKQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFellingAxeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFellingAxeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFellingAxeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKQStone(on root: SCNNode) {
        if root.childNode(withName: "htDKQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFellingAxeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDKQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFellingAxeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDKQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFellingAxeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKQBase(on root: SCNNode) {
        if root.childNode(withName: "htDKQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFellingAxeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFellingAxeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFellingAxeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
