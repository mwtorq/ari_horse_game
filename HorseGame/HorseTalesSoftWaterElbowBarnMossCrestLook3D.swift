import SceneKit
import UIKit

/// Soft HT SoftWaterElbowBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterElbowBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXDBlooms(on: root)
        addGXDStems(on: root)
        addGXDLeaves(on: root)
        addGXDBees(on: root)
        addGXDDew(on: root)
        addGXDGrass(on: root)
        addGXDButterfly(on: root)
        addGXDStone(on: root)
        addGXDSoil(on: root)
        addGXDCloth(on: root)
        addGXDBase(on: root)
        addGXDShadow(on: root)
        polishSoftWaterElbowBarnMossCrestMaterials(on: root)
    }

    private static func addGXDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterElbowBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXDStems(on root: SCNNode) {
        if root.childNode(withName: "htGXDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterElbowBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterElbowBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXDBees(on root: SCNNode) {
        if root.childNode(withName: "htGXDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterElbowBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXDDew(on root: SCNNode) {
        if root.childNode(withName: "htGXDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterElbowBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXDGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterElbowBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterElbowBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXDStone(on root: SCNNode) {
        if root.childNode(withName: "htGXDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterElbowBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXDSoil(on root: SCNNode) {
        if root.childNode(withName: "htGXDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaterElbowBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXDCloth(on root: SCNNode) {
        if root.childNode(withName: "htGXDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaterElbowBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXDBase(on root: SCNNode) {
        if root.childNode(withName: "htGXDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaterElbowBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXDShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaterElbowBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterElbowBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
