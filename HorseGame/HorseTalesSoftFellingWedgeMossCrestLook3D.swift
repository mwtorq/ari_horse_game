import SceneKit
import UIKit

/// Soft HT SoftFellingWedgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFellingWedgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKMBlooms(on: root)
        addDKMStems(on: root)
        addDKMLeaves(on: root)
        addDKMBees(on: root)
        addDKMDew(on: root)
        addDKMGrass(on: root)
        addDKMButterfly(on: root)
        addDKMStone(on: root)
        addDKMSoil(on: root)
        addDKMCloth(on: root)
        addDKMBase(on: root)
        addDKMShadow(on: root)
        polishSoftFellingWedgeMossCrestMaterials(on: root)
    }

    private static func addDKMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKMBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFellingWedgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKMStems(on root: SCNNode) {
        if root.childNode(withName: "htDKMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKMStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFellingWedgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKMLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFellingWedgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKMBees(on root: SCNNode) {
        if root.childNode(withName: "htDKMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKMBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFellingWedgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKMDew(on root: SCNNode) {
        if root.childNode(withName: "htDKMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKMDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFellingWedgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKMGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFellingWedgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKMButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFellingWedgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKMStone(on root: SCNNode) {
        if root.childNode(withName: "htDKMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKMStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFellingWedgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDKMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKMSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFellingWedgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDKMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKMCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFellingWedgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKMBase(on root: SCNNode) {
        if root.childNode(withName: "htDKMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKMBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFellingWedgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKMShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFellingWedgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFellingWedgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
