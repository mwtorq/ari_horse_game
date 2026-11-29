import SceneKit
import UIKit

/// Soft HT SoftEuroWalkerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEuroWalkerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGINBlooms(on: root)
        addGINStems(on: root)
        addGINLeaves(on: root)
        addGINBees(on: root)
        addGINDew(on: root)
        addGINGrass(on: root)
        addGINButterfly(on: root)
        addGINStone(on: root)
        addGINSoil(on: root)
        addGINCloth(on: root)
        addGINBase(on: root)
        addGINShadow(on: root)
        polishSoftEuroWalkerBarnMossCrestMaterials(on: root)
    }

    private static func addGINBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGINBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGINBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEuroWalkerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGINStems(on root: SCNNode) {
        if root.childNode(withName: "htGINStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGINStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEuroWalkerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGINLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGINLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGINLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEuroWalkerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGINBees(on root: SCNNode) {
        if root.childNode(withName: "htGINBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGINBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEuroWalkerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGINDew(on root: SCNNode) {
        if root.childNode(withName: "htGINDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGINDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEuroWalkerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGINGrass(on root: SCNNode) {
        if root.childNode(withName: "htGINGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGINGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEuroWalkerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGINButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGINButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGINButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEuroWalkerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGINStone(on root: SCNNode) {
        if root.childNode(withName: "htGINStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGINStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEuroWalkerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGINSoil(on root: SCNNode) {
        if root.childNode(withName: "htGINSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGINSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEuroWalkerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGINCloth(on root: SCNNode) {
        if root.childNode(withName: "htGINCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGINCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEuroWalkerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGINBase(on root: SCNNode) {
        if root.childNode(withName: "htGINBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGINBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEuroWalkerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGINShadow(on root: SCNNode) {
        if root.childNode(withName: "htGINShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGINShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEuroWalkerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEuroWalkerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
