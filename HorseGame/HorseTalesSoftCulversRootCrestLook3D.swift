import SceneKit
import UIKit

/// Soft HT SoftCulversRootCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCulversRootCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCrvBlooms(on: root)
        addCrvStems(on: root)
        addCrvLeaves(on: root)
        addCrvBees(on: root)
        addCrvDew(on: root)
        addCrvGrass(on: root)
        addCrvButterfly(on: root)
        addCrvStone(on: root)
        addCrvSoil(on: root)
        addCrvCloth(on: root)
        addCrvBase(on: root)
        addCrvShadow(on: root)
        polishSoftCulversRootCrestMaterials(on: root)
    }

    private static func addCrvBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCrvBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrvBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCulversRootCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrvStems(on root: SCNNode) {
        if root.childNode(withName: "htCrvStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrvStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCulversRootCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrvLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCrvLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrvLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCulversRootCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCrvBees(on root: SCNNode) {
        if root.childNode(withName: "htCrvBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrvBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCulversRootCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrvDew(on root: SCNNode) {
        if root.childNode(withName: "htCrvDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrvDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCulversRootCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCrvGrass(on root: SCNNode) {
        if root.childNode(withName: "htCrvGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrvGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCulversRootCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCrvButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCrvButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrvButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCulversRootCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrvStone(on root: SCNNode) {
        if root.childNode(withName: "htCrvStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrvStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCulversRootCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrvSoil(on root: SCNNode) {
        if root.childNode(withName: "htCrvSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrvSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCulversRootCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrvCloth(on root: SCNNode) {
        if root.childNode(withName: "htCrvCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrvCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCulversRootCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrvBase(on root: SCNNode) {
        if root.childNode(withName: "htCrvBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrvBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCulversRootCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrvShadow(on root: SCNNode) {
        if root.childNode(withName: "htCrvShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrvShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCulversRootCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCulversRootCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
