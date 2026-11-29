import SceneKit
import UIKit

/// Soft HT SoftCrossTieFlyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieFlyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDOBlooms(on: root)
        addHDOStems(on: root)
        addHDOLeaves(on: root)
        addHDOBees(on: root)
        addHDODew(on: root)
        addHDOGrass(on: root)
        addHDOButterfly(on: root)
        addHDOStone(on: root)
        addHDOSoil(on: root)
        addHDOCloth(on: root)
        addHDOBase(on: root)
        addHDOShadow(on: root)
        polishSoftCrossTieFlyMossCrestMaterials(on: root)
    }

    private static func addHDOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieFlyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDOStems(on root: SCNNode) {
        if root.childNode(withName: "htHDOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieFlyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieFlyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDOBees(on root: SCNNode) {
        if root.childNode(withName: "htHDOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieFlyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDODew(on root: SCNNode) {
        if root.childNode(withName: "htHDODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieFlyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieFlyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieFlyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDOStone(on root: SCNNode) {
        if root.childNode(withName: "htHDOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieFlyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHDOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrossTieFlyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHDOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrossTieFlyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDOBase(on root: SCNNode) {
        if root.childNode(withName: "htHDOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrossTieFlyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCrossTieFlyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieFlyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
