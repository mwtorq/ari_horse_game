import SceneKit
import UIKit

/// Soft HT SoftScrewStakeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrewStakeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNTBlooms(on: root)
        addCNTStems(on: root)
        addCNTLeaves(on: root)
        addCNTBees(on: root)
        addCNTDew(on: root)
        addCNTGrass(on: root)
        addCNTButterfly(on: root)
        addCNTStone(on: root)
        addCNTSoil(on: root)
        addCNTCloth(on: root)
        addCNTBase(on: root)
        addCNTShadow(on: root)
        polishSoftScrewStakeMossCrestMaterials(on: root)
    }

    private static func addCNTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNTBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrewStakeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNTStems(on root: SCNNode) {
        if root.childNode(withName: "htCNTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNTStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrewStakeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNTLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrewStakeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNTBees(on root: SCNNode) {
        if root.childNode(withName: "htCNTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNTBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrewStakeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNTDew(on root: SCNNode) {
        if root.childNode(withName: "htCNTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNTDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrewStakeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNTGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNTGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrewStakeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNTButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrewStakeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNTStone(on root: SCNNode) {
        if root.childNode(withName: "htCNTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNTStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrewStakeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNTSoil(on root: SCNNode) {
        if root.childNode(withName: "htCNTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNTSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScrewStakeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNTCloth(on root: SCNNode) {
        if root.childNode(withName: "htCNTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNTCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScrewStakeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNTBase(on root: SCNNode) {
        if root.childNode(withName: "htCNTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNTBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScrewStakeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNTShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNTShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScrewStakeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrewStakeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
