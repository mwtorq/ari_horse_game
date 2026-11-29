import SceneKit
import UIKit

/// Soft HT SoftBookendMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBookendMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHsiBlooms(on: root)
        addHsiStems(on: root)
        addHsiLeaves(on: root)
        addHsiBees(on: root)
        addHsiDew(on: root)
        addHsiGrass(on: root)
        addHsiButterfly(on: root)
        addHsiStone(on: root)
        addHsiSoil(on: root)
        addHsiCloth(on: root)
        addHsiBase(on: root)
        addHsiShadow(on: root)
        polishSoftBookendMossCrestMaterials(on: root)
    }

    private static func addHsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBookendMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHsiStems(on root: SCNNode) {
        if root.childNode(withName: "htHsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBookendMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBookendMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHsiBees(on root: SCNNode) {
        if root.childNode(withName: "htHsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBookendMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHsiDew(on root: SCNNode) {
        if root.childNode(withName: "htHsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBookendMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htHsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBookendMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBookendMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHsiStone(on root: SCNNode) {
        if root.childNode(withName: "htHsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBookendMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htHsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBookendMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htHsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBookendMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHsiBase(on root: SCNNode) {
        if root.childNode(withName: "htHsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBookendMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htHsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHsiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBookendMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBookendMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
