import SceneKit
import UIKit

/// Soft HT SoftBadgeTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNHBlooms(on: root)
        addJNHStems(on: root)
        addJNHLeaves(on: root)
        addJNHBees(on: root)
        addJNHDew(on: root)
        addJNHGrass(on: root)
        addJNHButterfly(on: root)
        addJNHStone(on: root)
        addJNHSoil(on: root)
        addJNHCloth(on: root)
        addJNHBase(on: root)
        addJNHShadow(on: root)
        polishSoftBadgeTrayBarnMossCrestMaterials(on: root)
    }

    private static func addJNHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNHBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNHStems(on root: SCNNode) {
        if root.childNode(withName: "htJNHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNHStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNHLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNHBees(on root: SCNNode) {
        if root.childNode(withName: "htJNHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNHBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNHDew(on root: SCNNode) {
        if root.childNode(withName: "htJNHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNHDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNHGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNHGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNHButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNHStone(on root: SCNNode) {
        if root.childNode(withName: "htJNHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNHStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNHSoil(on root: SCNNode) {
        if root.childNode(withName: "htJNHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNHSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBadgeTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNHCloth(on root: SCNNode) {
        if root.childNode(withName: "htJNHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNHCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBadgeTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNHBase(on root: SCNNode) {
        if root.childNode(withName: "htJNHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNHBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBadgeTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNHShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNHShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBadgeTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
