import SceneKit
import UIKit

/// Soft HT SoftTeloschistesCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTeloschistesCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEgwBlooms(on: root)
        addEgwStems(on: root)
        addEgwLeaves(on: root)
        addEgwBees(on: root)
        addEgwDew(on: root)
        addEgwGrass(on: root)
        addEgwButterfly(on: root)
        addEgwStone(on: root)
        addEgwSoil(on: root)
        addEgwCloth(on: root)
        addEgwBase(on: root)
        addEgwShadow(on: root)
        polishSoftTeloschistesCrestMaterials(on: root)
    }

    private static func addEgwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEgwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTeloschistesCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEgwStems(on root: SCNNode) {
        if root.childNode(withName: "htEgwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTeloschistesCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEgwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEgwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTeloschistesCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEgwBees(on root: SCNNode) {
        if root.childNode(withName: "htEgwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTeloschistesCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEgwDew(on root: SCNNode) {
        if root.childNode(withName: "htEgwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTeloschistesCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEgwGrass(on root: SCNNode) {
        if root.childNode(withName: "htEgwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTeloschistesCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEgwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEgwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTeloschistesCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEgwStone(on root: SCNNode) {
        if root.childNode(withName: "htEgwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTeloschistesCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEgwSoil(on root: SCNNode) {
        if root.childNode(withName: "htEgwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTeloschistesCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEgwCloth(on root: SCNNode) {
        if root.childNode(withName: "htEgwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTeloschistesCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEgwBase(on root: SCNNode) {
        if root.childNode(withName: "htEgwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTeloschistesCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEgwShadow(on root: SCNNode) {
        if root.childNode(withName: "htEgwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEgwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTeloschistesCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTeloschistesCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
