import SceneKit
import UIKit

/// Soft HT SoftHalfPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalfPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDABlooms(on: root)
        addBDAStems(on: root)
        addBDALeaves(on: root)
        addBDABees(on: root)
        addBDADew(on: root)
        addBDAGrass(on: root)
        addBDAButterfly(on: root)
        addBDAStone(on: root)
        addBDASoil(on: root)
        addBDACloth(on: root)
        addBDABase(on: root)
        addBDAShadow(on: root)
        polishSoftHalfPadMossCrestMaterials(on: root)
    }

    private static func addBDABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalfPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDAStems(on root: SCNNode) {
        if root.childNode(withName: "htBDAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalfPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalfPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDABees(on root: SCNNode) {
        if root.childNode(withName: "htBDABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalfPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDADew(on root: SCNNode) {
        if root.childNode(withName: "htBDADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalfPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalfPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalfPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDAStone(on root: SCNNode) {
        if root.childNode(withName: "htBDAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalfPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDASoil(on root: SCNNode) {
        if root.childNode(withName: "htBDASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalfPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDACloth(on root: SCNNode) {
        if root.childNode(withName: "htBDACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalfPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDABase(on root: SCNNode) {
        if root.childNode(withName: "htBDABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalfPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalfPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalfPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
