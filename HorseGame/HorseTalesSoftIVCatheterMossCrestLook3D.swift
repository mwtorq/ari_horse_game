import SceneKit
import UIKit

/// Soft HT SoftIVCatheterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIVCatheterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKDBlooms(on: root)
        addCKDStems(on: root)
        addCKDLeaves(on: root)
        addCKDBees(on: root)
        addCKDDew(on: root)
        addCKDGrass(on: root)
        addCKDButterfly(on: root)
        addCKDStone(on: root)
        addCKDSoil(on: root)
        addCKDCloth(on: root)
        addCKDBase(on: root)
        addCKDShadow(on: root)
        polishSoftIVCatheterMossCrestMaterials(on: root)
    }

    private static func addCKDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKDBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softIVCatheterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKDStems(on root: SCNNode) {
        if root.childNode(withName: "htCKDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKDStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softIVCatheterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKDLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softIVCatheterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKDBees(on root: SCNNode) {
        if root.childNode(withName: "htCKDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKDBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softIVCatheterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKDDew(on root: SCNNode) {
        if root.childNode(withName: "htCKDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKDDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softIVCatheterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKDGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKDGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softIVCatheterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKDButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softIVCatheterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKDStone(on root: SCNNode) {
        if root.childNode(withName: "htCKDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKDStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softIVCatheterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKDSoil(on root: SCNNode) {
        if root.childNode(withName: "htCKDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKDSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softIVCatheterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKDCloth(on root: SCNNode) {
        if root.childNode(withName: "htCKDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKDCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softIVCatheterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKDBase(on root: SCNNode) {
        if root.childNode(withName: "htCKDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKDBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softIVCatheterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKDShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKDShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softIVCatheterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIVCatheterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
