import SceneKit
import UIKit

/// Soft HT SoftBiscuitTinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBiscuitTinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMnaBlooms(on: root)
        addMnaStems(on: root)
        addMnaLeaves(on: root)
        addMnaBees(on: root)
        addMnaDew(on: root)
        addMnaGrass(on: root)
        addMnaButterfly(on: root)
        addMnaStone(on: root)
        addMnaSoil(on: root)
        addMnaCloth(on: root)
        addMnaBase(on: root)
        addMnaShadow(on: root)
        polishSoftBiscuitTinMossCrestMaterials(on: root)
    }

    private static func addMnaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMnaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnaBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBiscuitTinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMnaStems(on root: SCNNode) {
        if root.childNode(withName: "htMnaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnaStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBiscuitTinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMnaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMnaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnaLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBiscuitTinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMnaBees(on root: SCNNode) {
        if root.childNode(withName: "htMnaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnaBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBiscuitTinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMnaDew(on root: SCNNode) {
        if root.childNode(withName: "htMnaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnaDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBiscuitTinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMnaGrass(on root: SCNNode) {
        if root.childNode(withName: "htMnaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnaGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBiscuitTinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMnaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMnaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnaButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBiscuitTinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMnaStone(on root: SCNNode) {
        if root.childNode(withName: "htMnaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnaStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBiscuitTinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMnaSoil(on root: SCNNode) {
        if root.childNode(withName: "htMnaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnaSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBiscuitTinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMnaCloth(on root: SCNNode) {
        if root.childNode(withName: "htMnaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnaCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBiscuitTinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMnaBase(on root: SCNNode) {
        if root.childNode(withName: "htMnaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnaBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBiscuitTinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMnaShadow(on root: SCNNode) {
        if root.childNode(withName: "htMnaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMnaShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBiscuitTinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBiscuitTinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
