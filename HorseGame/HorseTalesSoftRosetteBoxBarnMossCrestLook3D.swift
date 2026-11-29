import SceneKit
import UIKit

/// Soft HT SoftRosetteBoxBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteBoxBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGJDBlooms(on: root)
        addGJDStems(on: root)
        addGJDLeaves(on: root)
        addGJDBees(on: root)
        addGJDDew(on: root)
        addGJDGrass(on: root)
        addGJDButterfly(on: root)
        addGJDStone(on: root)
        addGJDSoil(on: root)
        addGJDCloth(on: root)
        addGJDBase(on: root)
        addGJDShadow(on: root)
        polishSoftRosetteBoxBarnMossCrestMaterials(on: root)
    }

    private static func addGJDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGJDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteBoxBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJDStems(on root: SCNNode) {
        if root.childNode(withName: "htGJDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteBoxBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGJDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteBoxBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGJDBees(on root: SCNNode) {
        if root.childNode(withName: "htGJDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteBoxBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJDDew(on root: SCNNode) {
        if root.childNode(withName: "htGJDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteBoxBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGJDGrass(on root: SCNNode) {
        if root.childNode(withName: "htGJDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteBoxBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGJDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGJDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteBoxBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGJDStone(on root: SCNNode) {
        if root.childNode(withName: "htGJDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteBoxBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGJDSoil(on root: SCNNode) {
        if root.childNode(withName: "htGJDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosetteBoxBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJDCloth(on root: SCNNode) {
        if root.childNode(withName: "htGJDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosetteBoxBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJDBase(on root: SCNNode) {
        if root.childNode(withName: "htGJDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosetteBoxBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGJDShadow(on root: SCNNode) {
        if root.childNode(withName: "htGJDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGJDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRosetteBoxBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteBoxBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
