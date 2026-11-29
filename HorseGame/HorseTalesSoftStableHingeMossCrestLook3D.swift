import SceneKit
import UIKit

/// Soft HT SoftStableHingeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableHingeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQWBlooms(on: root)
        addGQWStems(on: root)
        addGQWLeaves(on: root)
        addGQWBees(on: root)
        addGQWDew(on: root)
        addGQWGrass(on: root)
        addGQWButterfly(on: root)
        addGQWStone(on: root)
        addGQWSoil(on: root)
        addGQWCloth(on: root)
        addGQWBase(on: root)
        addGQWShadow(on: root)
        polishSoftStableHingeMossCrestMaterials(on: root)
    }

    private static func addGQWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableHingeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQWStems(on root: SCNNode) {
        if root.childNode(withName: "htGQWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableHingeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableHingeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQWBees(on root: SCNNode) {
        if root.childNode(withName: "htGQWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableHingeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQWDew(on root: SCNNode) {
        if root.childNode(withName: "htGQWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableHingeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableHingeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableHingeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQWStone(on root: SCNNode) {
        if root.childNode(withName: "htGQWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableHingeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGQWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableHingeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGQWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableHingeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQWBase(on root: SCNNode) {
        if root.childNode(withName: "htGQWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableHingeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStableHingeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableHingeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
