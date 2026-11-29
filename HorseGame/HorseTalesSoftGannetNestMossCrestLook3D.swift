import SceneKit
import UIKit

/// Soft HT SoftGannetNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGannetNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLRBlooms(on: root)
        addBLRStems(on: root)
        addBLRLeaves(on: root)
        addBLRBees(on: root)
        addBLRDew(on: root)
        addBLRGrass(on: root)
        addBLRButterfly(on: root)
        addBLRStone(on: root)
        addBLRSoil(on: root)
        addBLRCloth(on: root)
        addBLRBase(on: root)
        addBLRShadow(on: root)
        polishSoftGannetNestMossCrestMaterials(on: root)
    }

    private static func addBLRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGannetNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLRStems(on root: SCNNode) {
        if root.childNode(withName: "htBLRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGannetNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGannetNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLRBees(on root: SCNNode) {
        if root.childNode(withName: "htBLRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGannetNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLRDew(on root: SCNNode) {
        if root.childNode(withName: "htBLRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGannetNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLRGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGannetNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGannetNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLRStone(on root: SCNNode) {
        if root.childNode(withName: "htBLRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGannetNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLRSoil(on root: SCNNode) {
        if root.childNode(withName: "htBLRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGannetNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLRCloth(on root: SCNNode) {
        if root.childNode(withName: "htBLRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGannetNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLRBase(on root: SCNNode) {
        if root.childNode(withName: "htBLRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGannetNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLRShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGannetNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGannetNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
