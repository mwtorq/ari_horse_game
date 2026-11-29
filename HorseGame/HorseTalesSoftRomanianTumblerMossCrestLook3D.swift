import SceneKit
import UIKit

/// Soft HT SoftRomanianTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRomanianTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBRDBlooms(on: root)
        addBRDStems(on: root)
        addBRDLeaves(on: root)
        addBRDBees(on: root)
        addBRDDew(on: root)
        addBRDGrass(on: root)
        addBRDButterfly(on: root)
        addBRDStone(on: root)
        addBRDSoil(on: root)
        addBRDCloth(on: root)
        addBRDBase(on: root)
        addBRDShadow(on: root)
        polishSoftRomanianTumblerMossCrestMaterials(on: root)
    }

    private static func addBRDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBRDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRomanianTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRDStems(on root: SCNNode) {
        if root.childNode(withName: "htBRDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRomanianTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRomanianTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBRDBees(on root: SCNNode) {
        if root.childNode(withName: "htBRDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRomanianTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRDDew(on root: SCNNode) {
        if root.childNode(withName: "htBRDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRomanianTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBRDGrass(on root: SCNNode) {
        if root.childNode(withName: "htBRDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRomanianTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBRDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBRDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRomanianTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRDStone(on root: SCNNode) {
        if root.childNode(withName: "htBRDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRomanianTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRDSoil(on root: SCNNode) {
        if root.childNode(withName: "htBRDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRomanianTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRDCloth(on root: SCNNode) {
        if root.childNode(withName: "htBRDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRomanianTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRDBase(on root: SCNNode) {
        if root.childNode(withName: "htBRDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRomanianTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRDShadow(on root: SCNNode) {
        if root.childNode(withName: "htBRDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRomanianTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRomanianTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
