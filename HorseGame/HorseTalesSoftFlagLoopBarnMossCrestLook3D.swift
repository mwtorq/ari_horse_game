import SceneKit
import UIKit

/// Soft HT SoftFlagLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlagLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIXGBlooms(on: root)
        addIXGStems(on: root)
        addIXGLeaves(on: root)
        addIXGBees(on: root)
        addIXGDew(on: root)
        addIXGGrass(on: root)
        addIXGButterfly(on: root)
        addIXGStone(on: root)
        addIXGSoil(on: root)
        addIXGCloth(on: root)
        addIXGBase(on: root)
        addIXGShadow(on: root)
        polishSoftFlagLoopBarnMossCrestMaterials(on: root)
    }

    private static func addIXGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIXGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlagLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXGStems(on root: SCNNode) {
        if root.childNode(withName: "htIXGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlagLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIXGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlagLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIXGBees(on root: SCNNode) {
        if root.childNode(withName: "htIXGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlagLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXGDew(on root: SCNNode) {
        if root.childNode(withName: "htIXGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlagLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIXGGrass(on root: SCNNode) {
        if root.childNode(withName: "htIXGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlagLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIXGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIXGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlagLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIXGStone(on root: SCNNode) {
        if root.childNode(withName: "htIXGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlagLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIXGSoil(on root: SCNNode) {
        if root.childNode(withName: "htIXGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlagLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXGCloth(on root: SCNNode) {
        if root.childNode(withName: "htIXGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlagLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXGBase(on root: SCNNode) {
        if root.childNode(withName: "htIXGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlagLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIXGShadow(on root: SCNNode) {
        if root.childNode(withName: "htIXGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIXGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFlagLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlagLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
