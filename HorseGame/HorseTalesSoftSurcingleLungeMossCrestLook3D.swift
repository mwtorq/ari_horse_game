import SceneKit
import UIKit

/// Soft HT SoftSurcingleLungeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSurcingleLungeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLWBlooms(on: root)
        addFLWStems(on: root)
        addFLWLeaves(on: root)
        addFLWBees(on: root)
        addFLWDew(on: root)
        addFLWGrass(on: root)
        addFLWButterfly(on: root)
        addFLWStone(on: root)
        addFLWSoil(on: root)
        addFLWCloth(on: root)
        addFLWBase(on: root)
        addFLWShadow(on: root)
        polishSoftSurcingleLungeMossCrestMaterials(on: root)
    }

    private static func addFLWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLWBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSurcingleLungeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLWStems(on root: SCNNode) {
        if root.childNode(withName: "htFLWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLWStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSurcingleLungeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLWLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSurcingleLungeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLWBees(on root: SCNNode) {
        if root.childNode(withName: "htFLWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLWBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSurcingleLungeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLWDew(on root: SCNNode) {
        if root.childNode(withName: "htFLWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLWDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSurcingleLungeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLWGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSurcingleLungeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLWButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSurcingleLungeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLWStone(on root: SCNNode) {
        if root.childNode(withName: "htFLWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLWStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSurcingleLungeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFLWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLWSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSurcingleLungeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFLWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLWCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSurcingleLungeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLWBase(on root: SCNNode) {
        if root.childNode(withName: "htFLWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLWBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSurcingleLungeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLWShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSurcingleLungeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSurcingleLungeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
