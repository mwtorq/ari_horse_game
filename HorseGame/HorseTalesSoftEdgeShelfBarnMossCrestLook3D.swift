import SceneKit
import UIKit

/// Soft HT SoftEdgeShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKDBlooms(on: root)
        addKKDStems(on: root)
        addKKDLeaves(on: root)
        addKKDBees(on: root)
        addKKDDew(on: root)
        addKKDGrass(on: root)
        addKKDButterfly(on: root)
        addKKDStone(on: root)
        addKKDSoil(on: root)
        addKKDCloth(on: root)
        addKKDBase(on: root)
        addKKDShadow(on: root)
        polishSoftEdgeShelfBarnMossCrestMaterials(on: root)
    }

    private static func addKKDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKDStems(on root: SCNNode) {
        if root.childNode(withName: "htKKDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKDBees(on root: SCNNode) {
        if root.childNode(withName: "htKKDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKDDew(on root: SCNNode) {
        if root.childNode(withName: "htKKDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKDGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKDStone(on root: SCNNode) {
        if root.childNode(withName: "htKKDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKDSoil(on root: SCNNode) {
        if root.childNode(withName: "htKKDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEdgeShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKDCloth(on root: SCNNode) {
        if root.childNode(withName: "htKKDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEdgeShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKDBase(on root: SCNNode) {
        if root.childNode(withName: "htKKDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEdgeShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKDShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEdgeShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
