import SceneKit
import UIKit

/// Soft HT SoftBadgeSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMVBlooms(on: root)
        addJMVStems(on: root)
        addJMVLeaves(on: root)
        addJMVBees(on: root)
        addJMVDew(on: root)
        addJMVGrass(on: root)
        addJMVButterfly(on: root)
        addJMVStone(on: root)
        addJMVSoil(on: root)
        addJMVCloth(on: root)
        addJMVBase(on: root)
        addJMVShadow(on: root)
        polishSoftBadgeSignBarnMossCrestMaterials(on: root)
    }

    private static func addJMVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMVStems(on root: SCNNode) {
        if root.childNode(withName: "htJMVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMVBees(on root: SCNNode) {
        if root.childNode(withName: "htJMVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMVDew(on root: SCNNode) {
        if root.childNode(withName: "htJMVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMVStone(on root: SCNNode) {
        if root.childNode(withName: "htJMVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJMVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBadgeSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJMVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBadgeSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMVBase(on root: SCNNode) {
        if root.childNode(withName: "htJMVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBadgeSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBadgeSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
