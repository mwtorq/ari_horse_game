import SceneKit
import UIKit

/// Soft HT SoftBarnRidgeVentMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnRidgeVentMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGODBlooms(on: root)
        addGODStems(on: root)
        addGODLeaves(on: root)
        addGODBees(on: root)
        addGODDew(on: root)
        addGODGrass(on: root)
        addGODButterfly(on: root)
        addGODStone(on: root)
        addGODSoil(on: root)
        addGODCloth(on: root)
        addGODBase(on: root)
        addGODShadow(on: root)
        polishSoftBarnRidgeVentMossCrestMaterials(on: root)
    }

    private static func addGODBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGODBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGODBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnRidgeVentMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGODStems(on root: SCNNode) {
        if root.childNode(withName: "htGODStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGODStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnRidgeVentMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGODLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGODLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGODLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnRidgeVentMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGODBees(on root: SCNNode) {
        if root.childNode(withName: "htGODBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGODBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnRidgeVentMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGODDew(on root: SCNNode) {
        if root.childNode(withName: "htGODDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGODDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnRidgeVentMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGODGrass(on root: SCNNode) {
        if root.childNode(withName: "htGODGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGODGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnRidgeVentMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGODButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGODButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGODButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnRidgeVentMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGODStone(on root: SCNNode) {
        if root.childNode(withName: "htGODStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGODStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnRidgeVentMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGODSoil(on root: SCNNode) {
        if root.childNode(withName: "htGODSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGODSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnRidgeVentMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGODCloth(on root: SCNNode) {
        if root.childNode(withName: "htGODCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGODCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnRidgeVentMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGODBase(on root: SCNNode) {
        if root.childNode(withName: "htGODBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGODBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnRidgeVentMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGODShadow(on root: SCNNode) {
        if root.childNode(withName: "htGODShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGODShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnRidgeVentMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnRidgeVentMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
