import SceneKit
import UIKit

/// Soft HT SoftNeedleShaftMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleShaftMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDDBlooms(on: root)
        addKDDStems(on: root)
        addKDDLeaves(on: root)
        addKDDBees(on: root)
        addKDDDew(on: root)
        addKDDGrass(on: root)
        addKDDButterfly(on: root)
        addKDDStone(on: root)
        addKDDSoil(on: root)
        addKDDCloth(on: root)
        addKDDBase(on: root)
        addKDDShadow(on: root)
        polishSoftNeedleShaftMossCrestMaterials(on: root)
    }

    private static func addKDDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleShaftMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDDStems(on root: SCNNode) {
        if root.childNode(withName: "htKDDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleShaftMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleShaftMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDDBees(on root: SCNNode) {
        if root.childNode(withName: "htKDDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleShaftMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDDDew(on root: SCNNode) {
        if root.childNode(withName: "htKDDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleShaftMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDDGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleShaftMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleShaftMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDDStone(on root: SCNNode) {
        if root.childNode(withName: "htKDDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleShaftMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDDSoil(on root: SCNNode) {
        if root.childNode(withName: "htKDDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNeedleShaftMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDDCloth(on root: SCNNode) {
        if root.childNode(withName: "htKDDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNeedleShaftMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDDBase(on root: SCNNode) {
        if root.childNode(withName: "htKDDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNeedleShaftMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDDShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNeedleShaftMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleShaftMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
