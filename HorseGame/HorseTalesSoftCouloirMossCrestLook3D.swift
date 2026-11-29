import SceneKit
import UIKit

/// Soft HT SoftCouloirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCouloirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBkxBlooms(on: root)
        addBkxStems(on: root)
        addBkxLeaves(on: root)
        addBkxBees(on: root)
        addBkxDew(on: root)
        addBkxGrass(on: root)
        addBkxButterfly(on: root)
        addBkxStone(on: root)
        addBkxSoil(on: root)
        addBkxCloth(on: root)
        addBkxBase(on: root)
        addBkxShadow(on: root)
        polishSoftCouloirMossCrestMaterials(on: root)
    }

    private static func addBkxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBkxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCouloirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBkxStems(on root: SCNNode) {
        if root.childNode(withName: "htBkxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCouloirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBkxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBkxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCouloirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBkxBees(on root: SCNNode) {
        if root.childNode(withName: "htBkxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCouloirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBkxDew(on root: SCNNode) {
        if root.childNode(withName: "htBkxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCouloirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBkxGrass(on root: SCNNode) {
        if root.childNode(withName: "htBkxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCouloirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBkxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBkxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCouloirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBkxStone(on root: SCNNode) {
        if root.childNode(withName: "htBkxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCouloirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBkxSoil(on root: SCNNode) {
        if root.childNode(withName: "htBkxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCouloirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBkxCloth(on root: SCNNode) {
        if root.childNode(withName: "htBkxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCouloirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBkxBase(on root: SCNNode) {
        if root.childNode(withName: "htBkxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCouloirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBkxShadow(on root: SCNNode) {
        if root.childNode(withName: "htBkxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBkxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCouloirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCouloirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
