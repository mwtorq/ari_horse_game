import SceneKit
import UIKit

/// Soft HT SoftSeepbankMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeepbankMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPpiBlooms(on: root)
        addPpiStems(on: root)
        addPpiLeaves(on: root)
        addPpiBees(on: root)
        addPpiDew(on: root)
        addPpiGrass(on: root)
        addPpiButterfly(on: root)
        addPpiStone(on: root)
        addPpiSoil(on: root)
        addPpiCloth(on: root)
        addPpiBase(on: root)
        addPpiShadow(on: root)
        polishSoftSeepbankMossCrestMaterials(on: root)
    }

    private static func addPpiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPpiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeepbankMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpiStems(on root: SCNNode) {
        if root.childNode(withName: "htPpiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeepbankMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPpiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeepbankMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPpiBees(on root: SCNNode) {
        if root.childNode(withName: "htPpiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeepbankMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpiDew(on root: SCNNode) {
        if root.childNode(withName: "htPpiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeepbankMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPpiGrass(on root: SCNNode) {
        if root.childNode(withName: "htPpiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeepbankMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPpiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPpiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeepbankMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPpiStone(on root: SCNNode) {
        if root.childNode(withName: "htPpiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeepbankMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPpiSoil(on root: SCNNode) {
        if root.childNode(withName: "htPpiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeepbankMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpiCloth(on root: SCNNode) {
        if root.childNode(withName: "htPpiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeepbankMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpiBase(on root: SCNNode) {
        if root.childNode(withName: "htPpiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeepbankMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPpiShadow(on root: SCNNode) {
        if root.childNode(withName: "htPpiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPpiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeepbankMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeepbankMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
