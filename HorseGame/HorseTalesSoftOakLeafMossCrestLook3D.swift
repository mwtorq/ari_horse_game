import SceneKit
import UIKit

/// Soft HT SoftOakLeafMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOakLeafMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNpjBlooms(on: root)
        addNpjStems(on: root)
        addNpjLeaves(on: root)
        addNpjBees(on: root)
        addNpjDew(on: root)
        addNpjGrass(on: root)
        addNpjButterfly(on: root)
        addNpjStone(on: root)
        addNpjSoil(on: root)
        addNpjCloth(on: root)
        addNpjBase(on: root)
        addNpjShadow(on: root)
        polishSoftOakLeafMossCrestMaterials(on: root)
    }

    private static func addNpjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNpjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpjBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softOakLeafMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNpjStems(on root: SCNNode) {
        if root.childNode(withName: "htNpjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpjStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softOakLeafMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNpjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNpjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpjLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softOakLeafMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNpjBees(on root: SCNNode) {
        if root.childNode(withName: "htNpjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpjBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softOakLeafMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNpjDew(on root: SCNNode) {
        if root.childNode(withName: "htNpjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpjDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softOakLeafMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNpjGrass(on root: SCNNode) {
        if root.childNode(withName: "htNpjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpjGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softOakLeafMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNpjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNpjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpjButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softOakLeafMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNpjStone(on root: SCNNode) {
        if root.childNode(withName: "htNpjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpjStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softOakLeafMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNpjSoil(on root: SCNNode) {
        if root.childNode(withName: "htNpjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpjSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOakLeafMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNpjCloth(on root: SCNNode) {
        if root.childNode(withName: "htNpjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpjCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOakLeafMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNpjBase(on root: SCNNode) {
        if root.childNode(withName: "htNpjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpjBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOakLeafMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNpjShadow(on root: SCNNode) {
        if root.childNode(withName: "htNpjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNpjShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOakLeafMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOakLeafMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
