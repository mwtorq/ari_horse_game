import SceneKit
import UIKit

/// Soft HT SoftCoreShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJXVBlooms(on: root)
        addJXVStems(on: root)
        addJXVLeaves(on: root)
        addJXVBees(on: root)
        addJXVDew(on: root)
        addJXVGrass(on: root)
        addJXVButterfly(on: root)
        addJXVStone(on: root)
        addJXVSoil(on: root)
        addJXVCloth(on: root)
        addJXVBase(on: root)
        addJXVShadow(on: root)
        polishSoftCoreShelfBarnMossCrestMaterials(on: root)
    }

    private static func addJXVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJXVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXVStems(on root: SCNNode) {
        if root.childNode(withName: "htJXVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJXVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJXVBees(on root: SCNNode) {
        if root.childNode(withName: "htJXVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXVDew(on root: SCNNode) {
        if root.childNode(withName: "htJXVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJXVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJXVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJXVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJXVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXVStone(on root: SCNNode) {
        if root.childNode(withName: "htJXVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJXVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJXVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXVBase(on root: SCNNode) {
        if root.childNode(withName: "htJXVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJXVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCoreShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
