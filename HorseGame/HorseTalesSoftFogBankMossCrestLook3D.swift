import SceneKit
import UIKit

/// Soft HT SoftFogBankMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFogBankMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUoyBlooms(on: root)
        addUoyStems(on: root)
        addUoyLeaves(on: root)
        addUoyBees(on: root)
        addUoyDew(on: root)
        addUoyGrass(on: root)
        addUoyButterfly(on: root)
        addUoyStone(on: root)
        addUoySoil(on: root)
        addUoyCloth(on: root)
        addUoyBase(on: root)
        addUoyShadow(on: root)
        polishSoftFogBankMossCrestMaterials(on: root)
    }

    private static func addUoyBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUoyBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUoyBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFogBankMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUoyStems(on root: SCNNode) {
        if root.childNode(withName: "htUoyStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUoyStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFogBankMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUoyLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUoyLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUoyLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFogBankMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUoyBees(on root: SCNNode) {
        if root.childNode(withName: "htUoyBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUoyBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFogBankMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUoyDew(on root: SCNNode) {
        if root.childNode(withName: "htUoyDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUoyDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFogBankMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUoyGrass(on root: SCNNode) {
        if root.childNode(withName: "htUoyGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUoyGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFogBankMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUoyButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUoyButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUoyButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFogBankMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUoyStone(on root: SCNNode) {
        if root.childNode(withName: "htUoyStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUoyStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFogBankMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUoySoil(on root: SCNNode) {
        if root.childNode(withName: "htUoySoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUoySoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFogBankMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUoyCloth(on root: SCNNode) {
        if root.childNode(withName: "htUoyCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUoyCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFogBankMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUoyBase(on root: SCNNode) {
        if root.childNode(withName: "htUoyBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUoyBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFogBankMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUoyShadow(on root: SCNNode) {
        if root.childNode(withName: "htUoyShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUoyShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFogBankMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFogBankMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
