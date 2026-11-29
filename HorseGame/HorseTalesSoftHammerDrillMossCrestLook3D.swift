import SceneKit
import UIKit

/// Soft HT SoftHammerDrillMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHammerDrillMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCVHBlooms(on: root)
        addCVHStems(on: root)
        addCVHLeaves(on: root)
        addCVHBees(on: root)
        addCVHDew(on: root)
        addCVHGrass(on: root)
        addCVHButterfly(on: root)
        addCVHStone(on: root)
        addCVHSoil(on: root)
        addCVHCloth(on: root)
        addCVHBase(on: root)
        addCVHShadow(on: root)
        polishSoftHammerDrillMossCrestMaterials(on: root)
    }

    private static func addCVHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCVHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVHBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHammerDrillMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVHStems(on root: SCNNode) {
        if root.childNode(withName: "htCVHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVHStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHammerDrillMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCVHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVHLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHammerDrillMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCVHBees(on root: SCNNode) {
        if root.childNode(withName: "htCVHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVHBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHammerDrillMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVHDew(on root: SCNNode) {
        if root.childNode(withName: "htCVHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVHDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHammerDrillMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCVHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCVHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVHGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHammerDrillMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCVHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCVHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVHButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHammerDrillMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCVHStone(on root: SCNNode) {
        if root.childNode(withName: "htCVHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVHStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHammerDrillMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCVHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCVHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVHSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHammerDrillMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCVHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVHCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHammerDrillMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVHBase(on root: SCNNode) {
        if root.childNode(withName: "htCVHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVHBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHammerDrillMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCVHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCVHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCVHShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHammerDrillMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHammerDrillMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
