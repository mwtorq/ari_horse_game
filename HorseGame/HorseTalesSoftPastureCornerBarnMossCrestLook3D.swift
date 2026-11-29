import SceneKit
import UIKit

/// Soft HT SoftPastureCornerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureCornerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGZDBlooms(on: root)
        addGZDStems(on: root)
        addGZDLeaves(on: root)
        addGZDBees(on: root)
        addGZDDew(on: root)
        addGZDGrass(on: root)
        addGZDButterfly(on: root)
        addGZDStone(on: root)
        addGZDSoil(on: root)
        addGZDCloth(on: root)
        addGZDBase(on: root)
        addGZDShadow(on: root)
        polishSoftPastureCornerBarnMossCrestMaterials(on: root)
    }

    private static func addGZDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGZDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureCornerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZDStems(on root: SCNNode) {
        if root.childNode(withName: "htGZDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureCornerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGZDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureCornerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGZDBees(on root: SCNNode) {
        if root.childNode(withName: "htGZDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureCornerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZDDew(on root: SCNNode) {
        if root.childNode(withName: "htGZDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureCornerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGZDGrass(on root: SCNNode) {
        if root.childNode(withName: "htGZDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureCornerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGZDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGZDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureCornerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGZDStone(on root: SCNNode) {
        if root.childNode(withName: "htGZDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureCornerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGZDSoil(on root: SCNNode) {
        if root.childNode(withName: "htGZDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPastureCornerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZDCloth(on root: SCNNode) {
        if root.childNode(withName: "htGZDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPastureCornerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZDBase(on root: SCNNode) {
        if root.childNode(withName: "htGZDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPastureCornerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGZDShadow(on root: SCNNode) {
        if root.childNode(withName: "htGZDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGZDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPastureCornerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureCornerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
