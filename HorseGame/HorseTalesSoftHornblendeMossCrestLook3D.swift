import SceneKit
import UIKit

/// Soft HT SoftHornblendeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHornblendeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHmwBlooms(on: root)
        addHmwStems(on: root)
        addHmwLeaves(on: root)
        addHmwBees(on: root)
        addHmwDew(on: root)
        addHmwGrass(on: root)
        addHmwButterfly(on: root)
        addHmwStone(on: root)
        addHmwSoil(on: root)
        addHmwCloth(on: root)
        addHmwBase(on: root)
        addHmwShadow(on: root)
        polishSoftHornblendeMossCrestMaterials(on: root)
    }

    private static func addHmwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHmwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmwBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHornblendeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmwStems(on root: SCNNode) {
        if root.childNode(withName: "htHmwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmwStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHornblendeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHmwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmwLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHornblendeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHmwBees(on root: SCNNode) {
        if root.childNode(withName: "htHmwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmwBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHornblendeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmwDew(on root: SCNNode) {
        if root.childNode(withName: "htHmwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmwDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHornblendeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHmwGrass(on root: SCNNode) {
        if root.childNode(withName: "htHmwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmwGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHornblendeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHmwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHmwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmwButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHornblendeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmwStone(on root: SCNNode) {
        if root.childNode(withName: "htHmwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmwStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHornblendeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmwSoil(on root: SCNNode) {
        if root.childNode(withName: "htHmwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmwSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHornblendeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmwCloth(on root: SCNNode) {
        if root.childNode(withName: "htHmwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmwCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHornblendeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmwBase(on root: SCNNode) {
        if root.childNode(withName: "htHmwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmwBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHornblendeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmwShadow(on root: SCNNode) {
        if root.childNode(withName: "htHmwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmwShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHornblendeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHornblendeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
