import SceneKit
import UIKit

/// Soft HT SoftOvenMittMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOvenMittMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDVDBlooms(on: root)
        addDVDStems(on: root)
        addDVDLeaves(on: root)
        addDVDBees(on: root)
        addDVDDew(on: root)
        addDVDGrass(on: root)
        addDVDButterfly(on: root)
        addDVDStone(on: root)
        addDVDSoil(on: root)
        addDVDCloth(on: root)
        addDVDBase(on: root)
        addDVDShadow(on: root)
        polishSoftOvenMittMossCrestMaterials(on: root)
    }

    private static func addDVDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDVDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softOvenMittMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVDStems(on root: SCNNode) {
        if root.childNode(withName: "htDVDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softOvenMittMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDVDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softOvenMittMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDVDBees(on root: SCNNode) {
        if root.childNode(withName: "htDVDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softOvenMittMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVDDew(on root: SCNNode) {
        if root.childNode(withName: "htDVDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softOvenMittMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDVDGrass(on root: SCNNode) {
        if root.childNode(withName: "htDVDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softOvenMittMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDVDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDVDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softOvenMittMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDVDStone(on root: SCNNode) {
        if root.childNode(withName: "htDVDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softOvenMittMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDVDSoil(on root: SCNNode) {
        if root.childNode(withName: "htDVDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softOvenMittMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVDCloth(on root: SCNNode) {
        if root.childNode(withName: "htDVDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softOvenMittMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVDBase(on root: SCNNode) {
        if root.childNode(withName: "htDVDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softOvenMittMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDVDShadow(on root: SCNNode) {
        if root.childNode(withName: "htDVDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDVDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softOvenMittMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOvenMittMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
