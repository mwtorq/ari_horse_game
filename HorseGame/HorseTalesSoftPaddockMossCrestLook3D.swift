import SceneKit
import UIKit

/// Soft HT SoftPaddockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaddockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKbwBlooms(on: root)
        addKbwStems(on: root)
        addKbwLeaves(on: root)
        addKbwBees(on: root)
        addKbwDew(on: root)
        addKbwGrass(on: root)
        addKbwButterfly(on: root)
        addKbwStone(on: root)
        addKbwSoil(on: root)
        addKbwCloth(on: root)
        addKbwBase(on: root)
        addKbwShadow(on: root)
        polishSoftPaddockMossCrestMaterials(on: root)
    }

    private static func addKbwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKbwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaddockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKbwStems(on root: SCNNode) {
        if root.childNode(withName: "htKbwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaddockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKbwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKbwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaddockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKbwBees(on root: SCNNode) {
        if root.childNode(withName: "htKbwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaddockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKbwDew(on root: SCNNode) {
        if root.childNode(withName: "htKbwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaddockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKbwGrass(on root: SCNNode) {
        if root.childNode(withName: "htKbwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaddockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKbwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKbwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaddockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKbwStone(on root: SCNNode) {
        if root.childNode(withName: "htKbwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaddockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKbwSoil(on root: SCNNode) {
        if root.childNode(withName: "htKbwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPaddockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKbwCloth(on root: SCNNode) {
        if root.childNode(withName: "htKbwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPaddockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKbwBase(on root: SCNNode) {
        if root.childNode(withName: "htKbwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPaddockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKbwShadow(on root: SCNNode) {
        if root.childNode(withName: "htKbwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKbwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPaddockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaddockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
