import SceneKit
import UIKit

/// Soft HT SoftFuelFilterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFuelFilterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQXBlooms(on: root)
        addCQXStems(on: root)
        addCQXLeaves(on: root)
        addCQXBees(on: root)
        addCQXDew(on: root)
        addCQXGrass(on: root)
        addCQXButterfly(on: root)
        addCQXStone(on: root)
        addCQXSoil(on: root)
        addCQXCloth(on: root)
        addCQXBase(on: root)
        addCQXShadow(on: root)
        polishSoftFuelFilterMossCrestMaterials(on: root)
    }

    private static func addCQXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQXBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFuelFilterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQXStems(on root: SCNNode) {
        if root.childNode(withName: "htCQXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQXStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFuelFilterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQXLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFuelFilterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQXBees(on root: SCNNode) {
        if root.childNode(withName: "htCQXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQXBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFuelFilterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQXDew(on root: SCNNode) {
        if root.childNode(withName: "htCQXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQXDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFuelFilterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQXGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFuelFilterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQXButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFuelFilterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQXStone(on root: SCNNode) {
        if root.childNode(withName: "htCQXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQXStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFuelFilterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCQXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQXSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFuelFilterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCQXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQXCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFuelFilterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQXBase(on root: SCNNode) {
        if root.childNode(withName: "htCQXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQXBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFuelFilterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQXShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFuelFilterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFuelFilterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
