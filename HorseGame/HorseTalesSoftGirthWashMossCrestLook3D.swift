import SceneKit
import UIKit

/// Soft HT SoftGirthWashMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthWashMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWDBlooms(on: root)
        addHWDStems(on: root)
        addHWDLeaves(on: root)
        addHWDBees(on: root)
        addHWDDew(on: root)
        addHWDGrass(on: root)
        addHWDButterfly(on: root)
        addHWDStone(on: root)
        addHWDSoil(on: root)
        addHWDCloth(on: root)
        addHWDBase(on: root)
        addHWDShadow(on: root)
        polishSoftGirthWashMossCrestMaterials(on: root)
    }

    private static func addHWDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthWashMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWDStems(on root: SCNNode) {
        if root.childNode(withName: "htHWDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthWashMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthWashMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWDBees(on root: SCNNode) {
        if root.childNode(withName: "htHWDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthWashMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWDDew(on root: SCNNode) {
        if root.childNode(withName: "htHWDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthWashMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWDGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthWashMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthWashMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWDStone(on root: SCNNode) {
        if root.childNode(withName: "htHWDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthWashMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWDSoil(on root: SCNNode) {
        if root.childNode(withName: "htHWDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGirthWashMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWDCloth(on root: SCNNode) {
        if root.childNode(withName: "htHWDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGirthWashMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWDBase(on root: SCNNode) {
        if root.childNode(withName: "htHWDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGirthWashMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWDShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softGirthWashMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthWashMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
