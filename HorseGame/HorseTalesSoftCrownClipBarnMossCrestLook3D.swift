import SceneKit
import UIKit

/// Soft HT SoftCrownClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrownClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJHCBlooms(on: root)
        addJHCStems(on: root)
        addJHCLeaves(on: root)
        addJHCBees(on: root)
        addJHCDew(on: root)
        addJHCGrass(on: root)
        addJHCButterfly(on: root)
        addJHCStone(on: root)
        addJHCSoil(on: root)
        addJHCCloth(on: root)
        addJHCBase(on: root)
        addJHCShadow(on: root)
        polishSoftCrownClipBarnMossCrestMaterials(on: root)
    }

    private static func addJHCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJHCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrownClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHCStems(on root: SCNNode) {
        if root.childNode(withName: "htJHCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrownClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJHCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrownClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJHCBees(on root: SCNNode) {
        if root.childNode(withName: "htJHCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrownClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHCDew(on root: SCNNode) {
        if root.childNode(withName: "htJHCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrownClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJHCGrass(on root: SCNNode) {
        if root.childNode(withName: "htJHCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrownClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJHCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJHCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrownClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJHCStone(on root: SCNNode) {
        if root.childNode(withName: "htJHCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrownClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJHCSoil(on root: SCNNode) {
        if root.childNode(withName: "htJHCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrownClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHCCloth(on root: SCNNode) {
        if root.childNode(withName: "htJHCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrownClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHCBase(on root: SCNNode) {
        if root.childNode(withName: "htJHCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrownClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJHCShadow(on root: SCNNode) {
        if root.childNode(withName: "htJHCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJHCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCrownClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrownClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
