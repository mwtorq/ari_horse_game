import SceneKit
import UIKit

/// Soft HT SoftDelphiniumMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDelphiniumMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUmiBlooms(on: root)
        addUmiStems(on: root)
        addUmiLeaves(on: root)
        addUmiBees(on: root)
        addUmiDew(on: root)
        addUmiGrass(on: root)
        addUmiButterfly(on: root)
        addUmiStone(on: root)
        addUmiSoil(on: root)
        addUmiCloth(on: root)
        addUmiBase(on: root)
        addUmiShadow(on: root)
        polishSoftDelphiniumMossCrestMaterials(on: root)
    }

    private static func addUmiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUmiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDelphiniumMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUmiStems(on root: SCNNode) {
        if root.childNode(withName: "htUmiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDelphiniumMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUmiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUmiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDelphiniumMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUmiBees(on root: SCNNode) {
        if root.childNode(withName: "htUmiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDelphiniumMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUmiDew(on root: SCNNode) {
        if root.childNode(withName: "htUmiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDelphiniumMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUmiGrass(on root: SCNNode) {
        if root.childNode(withName: "htUmiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDelphiniumMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUmiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUmiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDelphiniumMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUmiStone(on root: SCNNode) {
        if root.childNode(withName: "htUmiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDelphiniumMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUmiSoil(on root: SCNNode) {
        if root.childNode(withName: "htUmiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDelphiniumMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUmiCloth(on root: SCNNode) {
        if root.childNode(withName: "htUmiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDelphiniumMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUmiBase(on root: SCNNode) {
        if root.childNode(withName: "htUmiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDelphiniumMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUmiShadow(on root: SCNNode) {
        if root.childNode(withName: "htUmiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUmiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDelphiniumMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDelphiniumMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
