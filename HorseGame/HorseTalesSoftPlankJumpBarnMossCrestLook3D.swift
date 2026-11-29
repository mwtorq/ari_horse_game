import SceneKit
import UIKit

/// Soft HT SoftPlankJumpBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlankJumpBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMDBlooms(on: root)
        addFMDStems(on: root)
        addFMDLeaves(on: root)
        addFMDBees(on: root)
        addFMDDew(on: root)
        addFMDGrass(on: root)
        addFMDButterfly(on: root)
        addFMDStone(on: root)
        addFMDSoil(on: root)
        addFMDCloth(on: root)
        addFMDBase(on: root)
        addFMDShadow(on: root)
        polishSoftPlankJumpBarnMossCrestMaterials(on: root)
    }

    private static func addFMDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlankJumpBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMDStems(on root: SCNNode) {
        if root.childNode(withName: "htFMDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlankJumpBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlankJumpBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMDBees(on root: SCNNode) {
        if root.childNode(withName: "htFMDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlankJumpBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMDDew(on root: SCNNode) {
        if root.childNode(withName: "htFMDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlankJumpBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMDGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlankJumpBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlankJumpBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMDStone(on root: SCNNode) {
        if root.childNode(withName: "htFMDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlankJumpBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMDSoil(on root: SCNNode) {
        if root.childNode(withName: "htFMDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlankJumpBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMDCloth(on root: SCNNode) {
        if root.childNode(withName: "htFMDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlankJumpBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMDBase(on root: SCNNode) {
        if root.childNode(withName: "htFMDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlankJumpBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMDShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPlankJumpBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlankJumpBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
