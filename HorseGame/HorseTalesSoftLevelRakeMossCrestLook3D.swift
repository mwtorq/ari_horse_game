import SceneKit
import UIKit

/// Soft HT SoftLevelRakeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLevelRakeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLTBlooms(on: root)
        addDLTStems(on: root)
        addDLTLeaves(on: root)
        addDLTBees(on: root)
        addDLTDew(on: root)
        addDLTGrass(on: root)
        addDLTButterfly(on: root)
        addDLTStone(on: root)
        addDLTSoil(on: root)
        addDLTCloth(on: root)
        addDLTBase(on: root)
        addDLTShadow(on: root)
        polishSoftLevelRakeMossCrestMaterials(on: root)
    }

    private static func addDLTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLTBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLevelRakeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLTStems(on root: SCNNode) {
        if root.childNode(withName: "htDLTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLTStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLevelRakeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLTLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLevelRakeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLTBees(on root: SCNNode) {
        if root.childNode(withName: "htDLTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLTBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLevelRakeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLTDew(on root: SCNNode) {
        if root.childNode(withName: "htDLTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLTDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLevelRakeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLTGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLTGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLevelRakeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLTButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLevelRakeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLTStone(on root: SCNNode) {
        if root.childNode(withName: "htDLTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLTStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLevelRakeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLTSoil(on root: SCNNode) {
        if root.childNode(withName: "htDLTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLTSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLevelRakeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLTCloth(on root: SCNNode) {
        if root.childNode(withName: "htDLTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLTCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLevelRakeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLTBase(on root: SCNNode) {
        if root.childNode(withName: "htDLTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLTBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLevelRakeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLTShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLTShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLevelRakeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLevelRakeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
