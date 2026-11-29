import SceneKit
import UIKit

/// Soft HT SoftCoreClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJXYBlooms(on: root)
        addJXYStems(on: root)
        addJXYLeaves(on: root)
        addJXYBees(on: root)
        addJXYDew(on: root)
        addJXYGrass(on: root)
        addJXYButterfly(on: root)
        addJXYStone(on: root)
        addJXYSoil(on: root)
        addJXYCloth(on: root)
        addJXYBase(on: root)
        addJXYShadow(on: root)
        polishSoftCoreClockBarnMossCrestMaterials(on: root)
    }

    private static func addJXYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJXYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXYStems(on root: SCNNode) {
        if root.childNode(withName: "htJXYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJXYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJXYBees(on root: SCNNode) {
        if root.childNode(withName: "htJXYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXYDew(on root: SCNNode) {
        if root.childNode(withName: "htJXYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJXYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJXYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJXYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJXYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXYStone(on root: SCNNode) {
        if root.childNode(withName: "htJXYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJXYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoreClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJXYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoreClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXYBase(on root: SCNNode) {
        if root.childNode(withName: "htJXYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoreClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJXYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softCoreClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
