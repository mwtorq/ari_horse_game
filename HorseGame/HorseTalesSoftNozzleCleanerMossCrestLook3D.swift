import SceneKit
import UIKit

/// Soft HT SoftNozzleCleanerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNozzleCleanerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKDBlooms(on: root)
        addEKDStems(on: root)
        addEKDLeaves(on: root)
        addEKDBees(on: root)
        addEKDDew(on: root)
        addEKDGrass(on: root)
        addEKDButterfly(on: root)
        addEKDStone(on: root)
        addEKDSoil(on: root)
        addEKDCloth(on: root)
        addEKDBase(on: root)
        addEKDShadow(on: root)
        polishSoftNozzleCleanerMossCrestMaterials(on: root)
    }

    private static func addEKDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softNozzleCleanerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKDStems(on root: SCNNode) {
        if root.childNode(withName: "htEKDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softNozzleCleanerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softNozzleCleanerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKDBees(on root: SCNNode) {
        if root.childNode(withName: "htEKDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softNozzleCleanerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKDDew(on root: SCNNode) {
        if root.childNode(withName: "htEKDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softNozzleCleanerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKDGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softNozzleCleanerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softNozzleCleanerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKDStone(on root: SCNNode) {
        if root.childNode(withName: "htEKDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softNozzleCleanerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKDSoil(on root: SCNNode) {
        if root.childNode(withName: "htEKDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNozzleCleanerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKDCloth(on root: SCNNode) {
        if root.childNode(withName: "htEKDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNozzleCleanerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKDBase(on root: SCNNode) {
        if root.childNode(withName: "htEKDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNozzleCleanerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKDShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNozzleCleanerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNozzleCleanerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
