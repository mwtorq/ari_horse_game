import SceneKit
import UIKit

/// Soft HT SoftStreamBankMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStreamBankMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQXBlooms(on: root)
        addAQXStems(on: root)
        addAQXLeaves(on: root)
        addAQXBees(on: root)
        addAQXDew(on: root)
        addAQXGrass(on: root)
        addAQXButterfly(on: root)
        addAQXStone(on: root)
        addAQXSoil(on: root)
        addAQXCloth(on: root)
        addAQXBase(on: root)
        addAQXShadow(on: root)
        polishSoftStreamBankMossCrestMaterials(on: root)
    }

    private static func addAQXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStreamBankMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQXStems(on root: SCNNode) {
        if root.childNode(withName: "htAQXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStreamBankMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStreamBankMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQXBees(on root: SCNNode) {
        if root.childNode(withName: "htAQXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStreamBankMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQXDew(on root: SCNNode) {
        if root.childNode(withName: "htAQXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStreamBankMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQXGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStreamBankMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStreamBankMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQXStone(on root: SCNNode) {
        if root.childNode(withName: "htAQXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStreamBankMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQXSoil(on root: SCNNode) {
        if root.childNode(withName: "htAQXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStreamBankMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQXCloth(on root: SCNNode) {
        if root.childNode(withName: "htAQXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStreamBankMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQXBase(on root: SCNNode) {
        if root.childNode(withName: "htAQXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStreamBankMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQXShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStreamBankMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStreamBankMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
