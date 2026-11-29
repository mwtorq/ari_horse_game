import SceneKit
import UIKit

/// Soft HT SoftFeedSiloMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedSiloMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addARGBlooms(on: root)
        addARGStems(on: root)
        addARGLeaves(on: root)
        addARGBees(on: root)
        addARGDew(on: root)
        addARGGrass(on: root)
        addARGButterfly(on: root)
        addARGStone(on: root)
        addARGSoil(on: root)
        addARGCloth(on: root)
        addARGBase(on: root)
        addARGShadow(on: root)
        polishSoftFeedSiloMossCrestMaterials(on: root)
    }

    private static func addARGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htARGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedSiloMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARGStems(on root: SCNNode) {
        if root.childNode(withName: "htARGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedSiloMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htARGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedSiloMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addARGBees(on root: SCNNode) {
        if root.childNode(withName: "htARGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedSiloMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARGDew(on root: SCNNode) {
        if root.childNode(withName: "htARGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedSiloMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addARGGrass(on root: SCNNode) {
        if root.childNode(withName: "htARGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedSiloMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addARGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htARGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedSiloMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARGStone(on root: SCNNode) {
        if root.childNode(withName: "htARGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedSiloMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARGSoil(on root: SCNNode) {
        if root.childNode(withName: "htARGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFeedSiloMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARGCloth(on root: SCNNode) {
        if root.childNode(withName: "htARGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFeedSiloMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARGBase(on root: SCNNode) {
        if root.childNode(withName: "htARGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFeedSiloMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARGShadow(on root: SCNNode) {
        if root.childNode(withName: "htARGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFeedSiloMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedSiloMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
