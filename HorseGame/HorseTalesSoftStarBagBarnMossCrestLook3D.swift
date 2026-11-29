import SceneKit
import UIKit

/// Soft HT SoftStarBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQDBlooms(on: root)
        addJQDStems(on: root)
        addJQDLeaves(on: root)
        addJQDBees(on: root)
        addJQDDew(on: root)
        addJQDGrass(on: root)
        addJQDButterfly(on: root)
        addJQDStone(on: root)
        addJQDSoil(on: root)
        addJQDCloth(on: root)
        addJQDBase(on: root)
        addJQDShadow(on: root)
        polishSoftStarBagBarnMossCrestMaterials(on: root)
    }

    private static func addJQDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQDStems(on root: SCNNode) {
        if root.childNode(withName: "htJQDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQDBees(on root: SCNNode) {
        if root.childNode(withName: "htJQDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQDDew(on root: SCNNode) {
        if root.childNode(withName: "htJQDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQDGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQDStone(on root: SCNNode) {
        if root.childNode(withName: "htJQDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQDSoil(on root: SCNNode) {
        if root.childNode(withName: "htJQDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStarBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQDCloth(on root: SCNNode) {
        if root.childNode(withName: "htJQDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStarBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQDBase(on root: SCNNode) {
        if root.childNode(withName: "htJQDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStarBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQDShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStarBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
