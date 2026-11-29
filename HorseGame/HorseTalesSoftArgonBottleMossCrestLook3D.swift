import SceneKit
import UIKit

/// Soft HT SoftArgonBottleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArgonBottleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEIDBlooms(on: root)
        addEIDStems(on: root)
        addEIDLeaves(on: root)
        addEIDBees(on: root)
        addEIDDew(on: root)
        addEIDGrass(on: root)
        addEIDButterfly(on: root)
        addEIDStone(on: root)
        addEIDSoil(on: root)
        addEIDCloth(on: root)
        addEIDBase(on: root)
        addEIDShadow(on: root)
        polishSoftArgonBottleMossCrestMaterials(on: root)
    }

    private static func addEIDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEIDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softArgonBottleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIDStems(on root: SCNNode) {
        if root.childNode(withName: "htEIDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softArgonBottleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEIDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softArgonBottleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEIDBees(on root: SCNNode) {
        if root.childNode(withName: "htEIDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softArgonBottleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIDDew(on root: SCNNode) {
        if root.childNode(withName: "htEIDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softArgonBottleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEIDGrass(on root: SCNNode) {
        if root.childNode(withName: "htEIDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softArgonBottleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEIDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEIDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softArgonBottleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIDStone(on root: SCNNode) {
        if root.childNode(withName: "htEIDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softArgonBottleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIDSoil(on root: SCNNode) {
        if root.childNode(withName: "htEIDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softArgonBottleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIDCloth(on root: SCNNode) {
        if root.childNode(withName: "htEIDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softArgonBottleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIDBase(on root: SCNNode) {
        if root.childNode(withName: "htEIDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softArgonBottleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIDShadow(on root: SCNNode) {
        if root.childNode(withName: "htEIDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softArgonBottleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArgonBottleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
