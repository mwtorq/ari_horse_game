import SceneKit
import UIKit

/// Soft HT SoftBerylMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBerylMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMmwBlooms(on: root)
        addMmwStems(on: root)
        addMmwLeaves(on: root)
        addMmwBees(on: root)
        addMmwDew(on: root)
        addMmwGrass(on: root)
        addMmwButterfly(on: root)
        addMmwStone(on: root)
        addMmwSoil(on: root)
        addMmwCloth(on: root)
        addMmwBase(on: root)
        addMmwShadow(on: root)
        polishSoftBerylMossCrestMaterials(on: root)
    }

    private static func addMmwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMmwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBerylMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmwStems(on root: SCNNode) {
        if root.childNode(withName: "htMmwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBerylMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMmwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMmwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBerylMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMmwBees(on root: SCNNode) {
        if root.childNode(withName: "htMmwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBerylMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmwDew(on root: SCNNode) {
        if root.childNode(withName: "htMmwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBerylMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMmwGrass(on root: SCNNode) {
        if root.childNode(withName: "htMmwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBerylMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMmwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMmwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBerylMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmwStone(on root: SCNNode) {
        if root.childNode(withName: "htMmwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBerylMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMmwSoil(on root: SCNNode) {
        if root.childNode(withName: "htMmwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBerylMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMmwCloth(on root: SCNNode) {
        if root.childNode(withName: "htMmwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBerylMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMmwBase(on root: SCNNode) {
        if root.childNode(withName: "htMmwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBerylMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMmwShadow(on root: SCNNode) {
        if root.childNode(withName: "htMmwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBerylMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBerylMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
