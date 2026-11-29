import SceneKit
import UIKit

/// Soft HT SoftShieldSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJORBlooms(on: root)
        addJORStems(on: root)
        addJORLeaves(on: root)
        addJORBees(on: root)
        addJORDew(on: root)
        addJORGrass(on: root)
        addJORButterfly(on: root)
        addJORStone(on: root)
        addJORSoil(on: root)
        addJORCloth(on: root)
        addJORBase(on: root)
        addJORShadow(on: root)
        polishSoftShieldSilverBarnMossCrestMaterials(on: root)
    }

    private static func addJORBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJORBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJORBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJORStems(on root: SCNNode) {
        if root.childNode(withName: "htJORStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJORStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJORLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJORLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJORLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJORBees(on root: SCNNode) {
        if root.childNode(withName: "htJORBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJORBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJORDew(on root: SCNNode) {
        if root.childNode(withName: "htJORDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJORDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJORGrass(on root: SCNNode) {
        if root.childNode(withName: "htJORGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJORGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJORButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJORButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJORButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJORStone(on root: SCNNode) {
        if root.childNode(withName: "htJORStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJORStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJORSoil(on root: SCNNode) {
        if root.childNode(withName: "htJORSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJORSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShieldSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJORCloth(on root: SCNNode) {
        if root.childNode(withName: "htJORCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJORCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShieldSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJORBase(on root: SCNNode) {
        if root.childNode(withName: "htJORBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJORBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShieldSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJORShadow(on root: SCNNode) {
        if root.childNode(withName: "htJORShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJORShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShieldSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
