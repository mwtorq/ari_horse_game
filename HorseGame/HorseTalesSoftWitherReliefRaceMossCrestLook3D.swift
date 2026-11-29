import SceneKit
import UIKit

/// Soft HT SoftWitherReliefRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWitherReliefRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMVBlooms(on: root)
        addGMVStems(on: root)
        addGMVLeaves(on: root)
        addGMVBees(on: root)
        addGMVDew(on: root)
        addGMVGrass(on: root)
        addGMVButterfly(on: root)
        addGMVStone(on: root)
        addGMVSoil(on: root)
        addGMVCloth(on: root)
        addGMVBase(on: root)
        addGMVShadow(on: root)
        polishSoftWitherReliefRaceMossCrestMaterials(on: root)
    }

    private static func addGMVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWitherReliefRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMVStems(on root: SCNNode) {
        if root.childNode(withName: "htGMVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWitherReliefRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWitherReliefRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMVBees(on root: SCNNode) {
        if root.childNode(withName: "htGMVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWitherReliefRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMVDew(on root: SCNNode) {
        if root.childNode(withName: "htGMVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWitherReliefRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWitherReliefRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWitherReliefRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMVStone(on root: SCNNode) {
        if root.childNode(withName: "htGMVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWitherReliefRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGMVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWitherReliefRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGMVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWitherReliefRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMVBase(on root: SCNNode) {
        if root.childNode(withName: "htGMVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWitherReliefRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWitherReliefRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWitherReliefRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
