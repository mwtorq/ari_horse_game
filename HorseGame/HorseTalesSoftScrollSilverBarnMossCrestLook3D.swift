import SceneKit
import UIKit

/// Soft HT SoftScrollSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJINBlooms(on: root)
        addJINStems(on: root)
        addJINLeaves(on: root)
        addJINBees(on: root)
        addJINDew(on: root)
        addJINGrass(on: root)
        addJINButterfly(on: root)
        addJINStone(on: root)
        addJINSoil(on: root)
        addJINCloth(on: root)
        addJINBase(on: root)
        addJINShadow(on: root)
        polishSoftScrollSilverBarnMossCrestMaterials(on: root)
    }

    private static func addJINBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJINBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJINBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJINStems(on root: SCNNode) {
        if root.childNode(withName: "htJINStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJINStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJINLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJINLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJINLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJINBees(on root: SCNNode) {
        if root.childNode(withName: "htJINBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJINBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJINDew(on root: SCNNode) {
        if root.childNode(withName: "htJINDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJINDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJINGrass(on root: SCNNode) {
        if root.childNode(withName: "htJINGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJINGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJINButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJINButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJINButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJINStone(on root: SCNNode) {
        if root.childNode(withName: "htJINStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJINStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJINSoil(on root: SCNNode) {
        if root.childNode(withName: "htJINSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJINSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScrollSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJINCloth(on root: SCNNode) {
        if root.childNode(withName: "htJINCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJINCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScrollSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJINBase(on root: SCNNode) {
        if root.childNode(withName: "htJINBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJINBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScrollSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJINShadow(on root: SCNNode) {
        if root.childNode(withName: "htJINShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJINShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScrollSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
