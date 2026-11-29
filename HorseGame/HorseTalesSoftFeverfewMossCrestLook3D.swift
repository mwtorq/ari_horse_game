import SceneKit
import UIKit

/// Soft HT SoftFeverfewMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeverfewMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMteBlooms(on: root)
        addMteStems(on: root)
        addMteLeaves(on: root)
        addMteBees(on: root)
        addMteDew(on: root)
        addMteGrass(on: root)
        addMteButterfly(on: root)
        addMteStone(on: root)
        addMteSoil(on: root)
        addMteCloth(on: root)
        addMteBase(on: root)
        addMteShadow(on: root)
        polishSoftFeverfewMossCrestMaterials(on: root)
    }

    private static func addMteBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMteBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMteBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeverfewMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMteStems(on root: SCNNode) {
        if root.childNode(withName: "htMteStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMteStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeverfewMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMteLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMteLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMteLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeverfewMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMteBees(on root: SCNNode) {
        if root.childNode(withName: "htMteBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMteBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeverfewMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMteDew(on root: SCNNode) {
        if root.childNode(withName: "htMteDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMteDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeverfewMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMteGrass(on root: SCNNode) {
        if root.childNode(withName: "htMteGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMteGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeverfewMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMteButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMteButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMteButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeverfewMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMteStone(on root: SCNNode) {
        if root.childNode(withName: "htMteStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMteStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeverfewMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMteSoil(on root: SCNNode) {
        if root.childNode(withName: "htMteSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMteSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFeverfewMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMteCloth(on root: SCNNode) {
        if root.childNode(withName: "htMteCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMteCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFeverfewMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMteBase(on root: SCNNode) {
        if root.childNode(withName: "htMteBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMteBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFeverfewMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMteShadow(on root: SCNNode) {
        if root.childNode(withName: "htMteShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMteShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFeverfewMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeverfewMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
