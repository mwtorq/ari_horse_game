import SceneKit
import UIKit

/// Soft HT SoftCupSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCJBlooms(on: root)
        addJCJStems(on: root)
        addJCJLeaves(on: root)
        addJCJBees(on: root)
        addJCJDew(on: root)
        addJCJGrass(on: root)
        addJCJButterfly(on: root)
        addJCJStone(on: root)
        addJCJSoil(on: root)
        addJCJCloth(on: root)
        addJCJBase(on: root)
        addJCJShadow(on: root)
        polishSoftCupSilverBarnMossCrestMaterials(on: root)
    }

    private static func addJCJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCJStems(on root: SCNNode) {
        if root.childNode(withName: "htJCJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCJBees(on root: SCNNode) {
        if root.childNode(withName: "htJCJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCJDew(on root: SCNNode) {
        if root.childNode(withName: "htJCJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCJStone(on root: SCNNode) {
        if root.childNode(withName: "htJCJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJCJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCupSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJCJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCupSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCJBase(on root: SCNNode) {
        if root.childNode(withName: "htJCJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCupSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCupSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
