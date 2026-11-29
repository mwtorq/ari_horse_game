import SceneKit
import UIKit

/// Soft HT SoftCrownPeakBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownPeakBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJGZBlooms(on: root)
        addJGZStems(on: root)
        addJGZLeaves(on: root)
        addJGZBees(on: root)
        addJGZDew(on: root)
        addJGZGrass(on: root)
        addJGZButterfly(on: root)
        addJGZStone(on: root)
        addJGZSoil(on: root)
        addJGZCloth(on: root)
        addJGZBase(on: root)
        addJGZShadow(on: root)
        polishSoftCrownPeakBarnMossCrestMaterials(on: root)
    }

    private static func addJGZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJGZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownPeakBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGZStems(on root: SCNNode) {
        if root.childNode(withName: "htJGZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownPeakBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJGZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownPeakBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJGZBees(on root: SCNNode) {
        if root.childNode(withName: "htJGZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownPeakBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGZDew(on root: SCNNode) {
        if root.childNode(withName: "htJGZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownPeakBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJGZGrass(on root: SCNNode) {
        if root.childNode(withName: "htJGZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownPeakBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJGZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJGZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownPeakBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJGZStone(on root: SCNNode) {
        if root.childNode(withName: "htJGZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownPeakBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJGZSoil(on root: SCNNode) {
        if root.childNode(withName: "htJGZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrownPeakBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGZCloth(on root: SCNNode) {
        if root.childNode(withName: "htJGZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrownPeakBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGZBase(on root: SCNNode) {
        if root.childNode(withName: "htJGZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrownPeakBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJGZShadow(on root: SCNNode) {
        if root.childNode(withName: "htJGZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJGZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrownPeakBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownPeakBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
