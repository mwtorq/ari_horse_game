import SceneKit
import UIKit

/// Soft HT SoftCenterlineBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCenterlineBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNDBlooms(on: root)
        addFNDStems(on: root)
        addFNDLeaves(on: root)
        addFNDBees(on: root)
        addFNDDew(on: root)
        addFNDGrass(on: root)
        addFNDButterfly(on: root)
        addFNDStone(on: root)
        addFNDSoil(on: root)
        addFNDCloth(on: root)
        addFNDBase(on: root)
        addFNDShadow(on: root)
        polishSoftCenterlineBarnMossCrestMaterials(on: root)
    }

    private static func addFNDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCenterlineBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNDStems(on root: SCNNode) {
        if root.childNode(withName: "htFNDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCenterlineBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCenterlineBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNDBees(on root: SCNNode) {
        if root.childNode(withName: "htFNDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCenterlineBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNDDew(on root: SCNNode) {
        if root.childNode(withName: "htFNDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCenterlineBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNDGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCenterlineBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCenterlineBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNDStone(on root: SCNNode) {
        if root.childNode(withName: "htFNDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCenterlineBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNDSoil(on root: SCNNode) {
        if root.childNode(withName: "htFNDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCenterlineBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNDCloth(on root: SCNNode) {
        if root.childNode(withName: "htFNDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCenterlineBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNDBase(on root: SCNNode) {
        if root.childNode(withName: "htFNDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCenterlineBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNDShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCenterlineBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCenterlineBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
