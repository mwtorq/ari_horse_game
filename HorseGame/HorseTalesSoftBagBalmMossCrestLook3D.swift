import SceneKit
import UIKit

/// Soft HT SoftBagBalmMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBagBalmMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCIXBlooms(on: root)
        addCIXStems(on: root)
        addCIXLeaves(on: root)
        addCIXBees(on: root)
        addCIXDew(on: root)
        addCIXGrass(on: root)
        addCIXButterfly(on: root)
        addCIXStone(on: root)
        addCIXSoil(on: root)
        addCIXCloth(on: root)
        addCIXBase(on: root)
        addCIXShadow(on: root)
        polishSoftBagBalmMossCrestMaterials(on: root)
    }

    private static func addCIXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCIXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIXBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBagBalmMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIXStems(on root: SCNNode) {
        if root.childNode(withName: "htCIXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIXStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBagBalmMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCIXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIXLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBagBalmMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCIXBees(on root: SCNNode) {
        if root.childNode(withName: "htCIXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIXBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBagBalmMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIXDew(on root: SCNNode) {
        if root.childNode(withName: "htCIXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIXDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBagBalmMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCIXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCIXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIXGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBagBalmMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCIXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCIXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIXButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBagBalmMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIXStone(on root: SCNNode) {
        if root.childNode(withName: "htCIXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIXStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBagBalmMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCIXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIXSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBagBalmMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCIXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIXCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBagBalmMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIXBase(on root: SCNNode) {
        if root.childNode(withName: "htCIXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIXBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBagBalmMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCIXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIXShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBagBalmMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBagBalmMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
