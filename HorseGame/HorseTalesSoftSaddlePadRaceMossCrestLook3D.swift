import SceneKit
import UIKit

/// Soft HT SoftSaddlePadRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddlePadRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMXBlooms(on: root)
        addGMXStems(on: root)
        addGMXLeaves(on: root)
        addGMXBees(on: root)
        addGMXDew(on: root)
        addGMXGrass(on: root)
        addGMXButterfly(on: root)
        addGMXStone(on: root)
        addGMXSoil(on: root)
        addGMXCloth(on: root)
        addGMXBase(on: root)
        addGMXShadow(on: root)
        polishSoftSaddlePadRaceMossCrestMaterials(on: root)
    }

    private static func addGMXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddlePadRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMXStems(on root: SCNNode) {
        if root.childNode(withName: "htGMXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddlePadRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddlePadRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMXBees(on root: SCNNode) {
        if root.childNode(withName: "htGMXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddlePadRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMXDew(on root: SCNNode) {
        if root.childNode(withName: "htGMXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddlePadRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMXGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddlePadRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddlePadRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMXStone(on root: SCNNode) {
        if root.childNode(withName: "htGMXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddlePadRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMXSoil(on root: SCNNode) {
        if root.childNode(withName: "htGMXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSaddlePadRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMXCloth(on root: SCNNode) {
        if root.childNode(withName: "htGMXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSaddlePadRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMXBase(on root: SCNNode) {
        if root.childNode(withName: "htGMXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSaddlePadRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMXShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSaddlePadRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddlePadRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
