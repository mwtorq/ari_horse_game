import SceneKit
import UIKit

/// Soft HT SoftBlanketCartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketCartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHRDBlooms(on: root)
        addHRDStems(on: root)
        addHRDLeaves(on: root)
        addHRDBees(on: root)
        addHRDDew(on: root)
        addHRDGrass(on: root)
        addHRDButterfly(on: root)
        addHRDStone(on: root)
        addHRDSoil(on: root)
        addHRDCloth(on: root)
        addHRDBase(on: root)
        addHRDShadow(on: root)
        polishSoftBlanketCartMossCrestMaterials(on: root)
    }

    private static func addHRDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHRDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketCartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRDStems(on root: SCNNode) {
        if root.childNode(withName: "htHRDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketCartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketCartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHRDBees(on root: SCNNode) {
        if root.childNode(withName: "htHRDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketCartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRDDew(on root: SCNNode) {
        if root.childNode(withName: "htHRDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketCartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHRDGrass(on root: SCNNode) {
        if root.childNode(withName: "htHRDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketCartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHRDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHRDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketCartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRDStone(on root: SCNNode) {
        if root.childNode(withName: "htHRDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketCartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRDSoil(on root: SCNNode) {
        if root.childNode(withName: "htHRDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlanketCartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRDCloth(on root: SCNNode) {
        if root.childNode(withName: "htHRDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlanketCartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRDBase(on root: SCNNode) {
        if root.childNode(withName: "htHRDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlanketCartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRDShadow(on root: SCNNode) {
        if root.childNode(withName: "htHRDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlanketCartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketCartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
