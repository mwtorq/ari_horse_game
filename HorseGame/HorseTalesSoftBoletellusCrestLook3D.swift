import SceneKit
import UIKit

/// Soft HT SoftBoletellusCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoletellusCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBoeBlooms(on: root)
        addBoeStems(on: root)
        addBoeLeaves(on: root)
        addBoeBees(on: root)
        addBoeDew(on: root)
        addBoeGrass(on: root)
        addBoeButterfly(on: root)
        addBoeStone(on: root)
        addBoeSoil(on: root)
        addBoeCloth(on: root)
        addBoeBase(on: root)
        addBoeShadow(on: root)
        polishSoftBoletellusCrestMaterials(on: root)
    }

    private static func addBoeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBoeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoeBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoletellusCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBoeStems(on root: SCNNode) {
        if root.childNode(withName: "htBoeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoeStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoletellusCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBoeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBoeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoeLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoletellusCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBoeBees(on root: SCNNode) {
        if root.childNode(withName: "htBoeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoeBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoletellusCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBoeDew(on root: SCNNode) {
        if root.childNode(withName: "htBoeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoeDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoletellusCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBoeGrass(on root: SCNNode) {
        if root.childNode(withName: "htBoeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoeGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoletellusCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBoeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBoeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoeButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoletellusCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBoeStone(on root: SCNNode) {
        if root.childNode(withName: "htBoeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoeStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoletellusCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBoeSoil(on root: SCNNode) {
        if root.childNode(withName: "htBoeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoeSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBoletellusCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBoeCloth(on root: SCNNode) {
        if root.childNode(withName: "htBoeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoeCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBoletellusCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBoeBase(on root: SCNNode) {
        if root.childNode(withName: "htBoeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoeBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBoletellusCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBoeShadow(on root: SCNNode) {
        if root.childNode(withName: "htBoeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBoeShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBoletellusCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoletellusCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
