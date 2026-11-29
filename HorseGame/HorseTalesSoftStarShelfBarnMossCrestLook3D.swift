import SceneKit
import UIKit

/// Soft HT SoftStarShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQLBlooms(on: root)
        addJQLStems(on: root)
        addJQLLeaves(on: root)
        addJQLBees(on: root)
        addJQLDew(on: root)
        addJQLGrass(on: root)
        addJQLButterfly(on: root)
        addJQLStone(on: root)
        addJQLSoil(on: root)
        addJQLCloth(on: root)
        addJQLBase(on: root)
        addJQLShadow(on: root)
        polishSoftStarShelfBarnMossCrestMaterials(on: root)
    }

    private static func addJQLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQLBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQLStems(on root: SCNNode) {
        if root.childNode(withName: "htJQLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQLStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQLLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQLBees(on root: SCNNode) {
        if root.childNode(withName: "htJQLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQLBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQLDew(on root: SCNNode) {
        if root.childNode(withName: "htJQLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQLDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQLGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQLGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQLButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQLStone(on root: SCNNode) {
        if root.childNode(withName: "htJQLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQLStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQLSoil(on root: SCNNode) {
        if root.childNode(withName: "htJQLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQLSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStarShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQLCloth(on root: SCNNode) {
        if root.childNode(withName: "htJQLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQLCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStarShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQLBase(on root: SCNNode) {
        if root.childNode(withName: "htJQLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQLBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStarShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQLShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQLShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStarShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
