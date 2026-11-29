import SceneKit
import UIKit

/// Soft HT SoftHickoryNutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHickoryNutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDckBlooms(on: root)
        addDckStems(on: root)
        addDckLeaves(on: root)
        addDckBees(on: root)
        addDckDew(on: root)
        addDckGrass(on: root)
        addDckButterfly(on: root)
        addDckStone(on: root)
        addDckSoil(on: root)
        addDckCloth(on: root)
        addDckBase(on: root)
        addDckShadow(on: root)
        polishSoftHickoryNutMossCrestMaterials(on: root)
    }

    private static func addDckBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDckBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDckBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHickoryNutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDckStems(on root: SCNNode) {
        if root.childNode(withName: "htDckStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDckStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHickoryNutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDckLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDckLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDckLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHickoryNutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDckBees(on root: SCNNode) {
        if root.childNode(withName: "htDckBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDckBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHickoryNutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDckDew(on root: SCNNode) {
        if root.childNode(withName: "htDckDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDckDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHickoryNutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDckGrass(on root: SCNNode) {
        if root.childNode(withName: "htDckGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDckGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHickoryNutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDckButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDckButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDckButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHickoryNutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDckStone(on root: SCNNode) {
        if root.childNode(withName: "htDckStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDckStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHickoryNutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDckSoil(on root: SCNNode) {
        if root.childNode(withName: "htDckSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDckSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHickoryNutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDckCloth(on root: SCNNode) {
        if root.childNode(withName: "htDckCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDckCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHickoryNutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDckBase(on root: SCNNode) {
        if root.childNode(withName: "htDckBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDckBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHickoryNutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDckShadow(on root: SCNNode) {
        if root.childNode(withName: "htDckShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDckShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHickoryNutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHickoryNutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
