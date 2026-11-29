import SceneKit
import UIKit

/// Soft HT SoftFeedCartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedCartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATOBlooms(on: root)
        addATOStems(on: root)
        addATOLeaves(on: root)
        addATOBees(on: root)
        addATODew(on: root)
        addATOGrass(on: root)
        addATOButterfly(on: root)
        addATOStone(on: root)
        addATOSoil(on: root)
        addATOCloth(on: root)
        addATOBase(on: root)
        addATOShadow(on: root)
        polishSoftFeedCartMossCrestMaterials(on: root)
    }

    private static func addATOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATOBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedCartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATOStems(on root: SCNNode) {
        if root.childNode(withName: "htATOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATOStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedCartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htATOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATOLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedCartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATOBees(on root: SCNNode) {
        if root.childNode(withName: "htATOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATOBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedCartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATODew(on root: SCNNode) {
        if root.childNode(withName: "htATODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATODew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedCartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATOGrass(on root: SCNNode) {
        if root.childNode(withName: "htATOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATOGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedCartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATOButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedCartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATOStone(on root: SCNNode) {
        if root.childNode(withName: "htATOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATOStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedCartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATOSoil(on root: SCNNode) {
        if root.childNode(withName: "htATOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATOSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedCartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATOCloth(on root: SCNNode) {
        if root.childNode(withName: "htATOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATOCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedCartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATOBase(on root: SCNNode) {
        if root.childNode(withName: "htATOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATOBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedCartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATOShadow(on root: SCNNode) {
        if root.childNode(withName: "htATOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATOShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedCartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedCartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
