import SceneKit
import UIKit

/// Soft HT SoftBeaverLodgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeaverLodgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOiqBlooms(on: root)
        addOiqStems(on: root)
        addOiqLeaves(on: root)
        addOiqBees(on: root)
        addOiqDew(on: root)
        addOiqGrass(on: root)
        addOiqButterfly(on: root)
        addOiqStone(on: root)
        addOiqSoil(on: root)
        addOiqCloth(on: root)
        addOiqBase(on: root)
        addOiqShadow(on: root)
        polishSoftBeaverLodgeMossCrestMaterials(on: root)
    }

    private static func addOiqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOiqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiqBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeaverLodgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOiqStems(on root: SCNNode) {
        if root.childNode(withName: "htOiqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiqStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeaverLodgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOiqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOiqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiqLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeaverLodgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOiqBees(on root: SCNNode) {
        if root.childNode(withName: "htOiqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiqBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeaverLodgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOiqDew(on root: SCNNode) {
        if root.childNode(withName: "htOiqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiqDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeaverLodgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOiqGrass(on root: SCNNode) {
        if root.childNode(withName: "htOiqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiqGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeaverLodgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOiqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOiqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiqButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeaverLodgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOiqStone(on root: SCNNode) {
        if root.childNode(withName: "htOiqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiqStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeaverLodgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOiqSoil(on root: SCNNode) {
        if root.childNode(withName: "htOiqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiqSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBeaverLodgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOiqCloth(on root: SCNNode) {
        if root.childNode(withName: "htOiqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiqCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBeaverLodgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOiqBase(on root: SCNNode) {
        if root.childNode(withName: "htOiqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiqBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBeaverLodgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOiqShadow(on root: SCNNode) {
        if root.childNode(withName: "htOiqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOiqShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBeaverLodgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeaverLodgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
