import SceneKit
import UIKit

/// Soft HT SoftEdgingSteelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgingSteelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDODBlooms(on: root)
        addDODStems(on: root)
        addDODLeaves(on: root)
        addDODBees(on: root)
        addDODDew(on: root)
        addDODGrass(on: root)
        addDODButterfly(on: root)
        addDODStone(on: root)
        addDODSoil(on: root)
        addDODCloth(on: root)
        addDODBase(on: root)
        addDODShadow(on: root)
        polishSoftEdgingSteelMossCrestMaterials(on: root)
    }

    private static func addDODBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDODBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDODBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgingSteelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDODStems(on root: SCNNode) {
        if root.childNode(withName: "htDODStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDODStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgingSteelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDODLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDODLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDODLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgingSteelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDODBees(on root: SCNNode) {
        if root.childNode(withName: "htDODBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDODBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgingSteelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDODDew(on root: SCNNode) {
        if root.childNode(withName: "htDODDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDODDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgingSteelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDODGrass(on root: SCNNode) {
        if root.childNode(withName: "htDODGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDODGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgingSteelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDODButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDODButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDODButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgingSteelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDODStone(on root: SCNNode) {
        if root.childNode(withName: "htDODStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDODStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgingSteelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDODSoil(on root: SCNNode) {
        if root.childNode(withName: "htDODSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDODSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEdgingSteelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDODCloth(on root: SCNNode) {
        if root.childNode(withName: "htDODCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDODCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEdgingSteelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDODBase(on root: SCNNode) {
        if root.childNode(withName: "htDODBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDODBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEdgingSteelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDODShadow(on root: SCNNode) {
        if root.childNode(withName: "htDODShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDODShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEdgingSteelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgingSteelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
