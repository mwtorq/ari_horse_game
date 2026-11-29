import SceneKit
import UIKit

/// Soft HT SoftRiserPadRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRiserPadRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMWBlooms(on: root)
        addGMWStems(on: root)
        addGMWLeaves(on: root)
        addGMWBees(on: root)
        addGMWDew(on: root)
        addGMWGrass(on: root)
        addGMWButterfly(on: root)
        addGMWStone(on: root)
        addGMWSoil(on: root)
        addGMWCloth(on: root)
        addGMWBase(on: root)
        addGMWShadow(on: root)
        polishSoftRiserPadRaceMossCrestMaterials(on: root)
    }

    private static func addGMWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRiserPadRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMWStems(on root: SCNNode) {
        if root.childNode(withName: "htGMWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRiserPadRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRiserPadRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMWBees(on root: SCNNode) {
        if root.childNode(withName: "htGMWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRiserPadRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMWDew(on root: SCNNode) {
        if root.childNode(withName: "htGMWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRiserPadRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRiserPadRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRiserPadRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMWStone(on root: SCNNode) {
        if root.childNode(withName: "htGMWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRiserPadRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGMWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRiserPadRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGMWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRiserPadRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMWBase(on root: SCNNode) {
        if root.childNode(withName: "htGMWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRiserPadRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRiserPadRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRiserPadRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
