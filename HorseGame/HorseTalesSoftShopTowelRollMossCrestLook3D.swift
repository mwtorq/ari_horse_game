import SceneKit
import UIKit

/// Soft HT SoftShopTowelRollMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShopTowelRollMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECPBlooms(on: root)
        addECPStems(on: root)
        addECPLeaves(on: root)
        addECPBees(on: root)
        addECPDew(on: root)
        addECPGrass(on: root)
        addECPButterfly(on: root)
        addECPStone(on: root)
        addECPSoil(on: root)
        addECPCloth(on: root)
        addECPBase(on: root)
        addECPShadow(on: root)
        polishSoftShopTowelRollMossCrestMaterials(on: root)
    }

    private static func addECPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softShopTowelRollMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECPStems(on root: SCNNode) {
        if root.childNode(withName: "htECPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softShopTowelRollMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htECPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softShopTowelRollMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECPBees(on root: SCNNode) {
        if root.childNode(withName: "htECPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softShopTowelRollMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECPDew(on root: SCNNode) {
        if root.childNode(withName: "htECPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softShopTowelRollMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECPGrass(on root: SCNNode) {
        if root.childNode(withName: "htECPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softShopTowelRollMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softShopTowelRollMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECPStone(on root: SCNNode) {
        if root.childNode(withName: "htECPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softShopTowelRollMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECPSoil(on root: SCNNode) {
        if root.childNode(withName: "htECPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShopTowelRollMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECPCloth(on root: SCNNode) {
        if root.childNode(withName: "htECPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShopTowelRollMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECPBase(on root: SCNNode) {
        if root.childNode(withName: "htECPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShopTowelRollMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECPShadow(on root: SCNNode) {
        if root.childNode(withName: "htECPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShopTowelRollMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShopTowelRollMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
