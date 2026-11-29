import SceneKit
import UIKit

/// Soft HT SoftSpoolGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBDBlooms(on: root)
        addKBDStems(on: root)
        addKBDLeaves(on: root)
        addKBDBees(on: root)
        addKBDDew(on: root)
        addKBDGrass(on: root)
        addKBDButterfly(on: root)
        addKBDStone(on: root)
        addKBDSoil(on: root)
        addKBDCloth(on: root)
        addKBDBase(on: root)
        addKBDShadow(on: root)
        polishSoftSpoolGreenBarnMossCrestMaterials(on: root)
    }

    private static func addKBDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBDStems(on root: SCNNode) {
        if root.childNode(withName: "htKBDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBDBees(on root: SCNNode) {
        if root.childNode(withName: "htKBDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBDDew(on root: SCNNode) {
        if root.childNode(withName: "htKBDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBDGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBDStone(on root: SCNNode) {
        if root.childNode(withName: "htKBDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBDSoil(on root: SCNNode) {
        if root.childNode(withName: "htKBDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpoolGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBDCloth(on root: SCNNode) {
        if root.childNode(withName: "htKBDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpoolGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBDBase(on root: SCNNode) {
        if root.childNode(withName: "htKBDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpoolGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBDShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpoolGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
