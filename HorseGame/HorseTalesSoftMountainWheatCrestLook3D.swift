import SceneKit
import UIKit

/// Soft HT SoftMountainWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMountainWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMwwBlooms(on: root)
        addMwwStems(on: root)
        addMwwLeaves(on: root)
        addMwwBees(on: root)
        addMwwDew(on: root)
        addMwwGrass(on: root)
        addMwwButterfly(on: root)
        addMwwStone(on: root)
        addMwwSoil(on: root)
        addMwwCloth(on: root)
        addMwwBase(on: root)
        addMwwShadow(on: root)
        polishSoftMountainWheatCrestMaterials(on: root)
    }

    private static func addMwwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMwwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMountainWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwwStems(on root: SCNNode) {
        if root.childNode(withName: "htMwwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMountainWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMwwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMwwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMountainWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMwwBees(on root: SCNNode) {
        if root.childNode(withName: "htMwwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMountainWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwwDew(on root: SCNNode) {
        if root.childNode(withName: "htMwwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMountainWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMwwGrass(on root: SCNNode) {
        if root.childNode(withName: "htMwwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMountainWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMwwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMwwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMountainWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwwStone(on root: SCNNode) {
        if root.childNode(withName: "htMwwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMountainWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMwwSoil(on root: SCNNode) {
        if root.childNode(withName: "htMwwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMountainWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwwCloth(on root: SCNNode) {
        if root.childNode(withName: "htMwwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMountainWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwwBase(on root: SCNNode) {
        if root.childNode(withName: "htMwwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMountainWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwwShadow(on root: SCNNode) {
        if root.childNode(withName: "htMwwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMountainWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMountainWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
