import SceneKit
import UIKit

/// Soft HT SoftNativeSilverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNativeSilverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSyiBlooms(on: root)
        addSyiStems(on: root)
        addSyiLeaves(on: root)
        addSyiBees(on: root)
        addSyiDew(on: root)
        addSyiGrass(on: root)
        addSyiButterfly(on: root)
        addSyiStone(on: root)
        addSyiSoil(on: root)
        addSyiCloth(on: root)
        addSyiBase(on: root)
        addSyiShadow(on: root)
        polishSoftNativeSilverMossCrestMaterials(on: root)
    }

    private static func addSyiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSyiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNativeSilverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSyiStems(on root: SCNNode) {
        if root.childNode(withName: "htSyiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNativeSilverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSyiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSyiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNativeSilverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSyiBees(on root: SCNNode) {
        if root.childNode(withName: "htSyiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNativeSilverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSyiDew(on root: SCNNode) {
        if root.childNode(withName: "htSyiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNativeSilverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSyiGrass(on root: SCNNode) {
        if root.childNode(withName: "htSyiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNativeSilverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSyiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSyiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNativeSilverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSyiStone(on root: SCNNode) {
        if root.childNode(withName: "htSyiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNativeSilverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSyiSoil(on root: SCNNode) {
        if root.childNode(withName: "htSyiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNativeSilverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSyiCloth(on root: SCNNode) {
        if root.childNode(withName: "htSyiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNativeSilverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSyiBase(on root: SCNNode) {
        if root.childNode(withName: "htSyiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNativeSilverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSyiShadow(on root: SCNNode) {
        if root.childNode(withName: "htSyiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSyiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNativeSilverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNativeSilverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
