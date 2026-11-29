import SceneKit
import UIKit

/// Soft HT SoftSnowStudMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSnowStudMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFHBlooms(on: root)
        addCFHStems(on: root)
        addCFHLeaves(on: root)
        addCFHBees(on: root)
        addCFHDew(on: root)
        addCFHGrass(on: root)
        addCFHButterfly(on: root)
        addCFHStone(on: root)
        addCFHSoil(on: root)
        addCFHCloth(on: root)
        addCFHBase(on: root)
        addCFHShadow(on: root)
        polishSoftSnowStudMossCrestMaterials(on: root)
    }

    private static func addCFHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFHBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSnowStudMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFHStems(on root: SCNNode) {
        if root.childNode(withName: "htCFHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFHStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSnowStudMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFHLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSnowStudMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFHBees(on root: SCNNode) {
        if root.childNode(withName: "htCFHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFHBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSnowStudMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFHDew(on root: SCNNode) {
        if root.childNode(withName: "htCFHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFHDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSnowStudMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFHGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSnowStudMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFHButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSnowStudMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFHStone(on root: SCNNode) {
        if root.childNode(withName: "htCFHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFHStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSnowStudMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCFHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFHSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSnowStudMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCFHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFHCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSnowStudMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFHBase(on root: SCNNode) {
        if root.childNode(withName: "htCFHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFHBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSnowStudMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFHShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSnowStudMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSnowStudMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
