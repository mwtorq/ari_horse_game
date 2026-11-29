import SceneKit
import UIKit

/// Soft HT SoftSporkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSporkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVqiBlooms(on: root)
        addVqiStems(on: root)
        addVqiLeaves(on: root)
        addVqiBees(on: root)
        addVqiDew(on: root)
        addVqiGrass(on: root)
        addVqiButterfly(on: root)
        addVqiStone(on: root)
        addVqiSoil(on: root)
        addVqiCloth(on: root)
        addVqiBase(on: root)
        addVqiShadow(on: root)
        polishSoftSporkMossCrestMaterials(on: root)
    }

    private static func addVqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSporkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVqiStems(on root: SCNNode) {
        if root.childNode(withName: "htVqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSporkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSporkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVqiBees(on root: SCNNode) {
        if root.childNode(withName: "htVqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSporkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVqiDew(on root: SCNNode) {
        if root.childNode(withName: "htVqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSporkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htVqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSporkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSporkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVqiStone(on root: SCNNode) {
        if root.childNode(withName: "htVqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSporkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htVqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSporkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htVqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSporkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVqiBase(on root: SCNNode) {
        if root.childNode(withName: "htVqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSporkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htVqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVqiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSporkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSporkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
