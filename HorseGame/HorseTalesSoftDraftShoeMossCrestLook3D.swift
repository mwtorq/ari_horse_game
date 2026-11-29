import SceneKit
import UIKit

/// Soft HT SoftDraftShoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDraftShoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCFTBlooms(on: root)
        addCFTStems(on: root)
        addCFTLeaves(on: root)
        addCFTBees(on: root)
        addCFTDew(on: root)
        addCFTGrass(on: root)
        addCFTButterfly(on: root)
        addCFTStone(on: root)
        addCFTSoil(on: root)
        addCFTCloth(on: root)
        addCFTBase(on: root)
        addCFTShadow(on: root)
        polishSoftDraftShoeMossCrestMaterials(on: root)
    }

    private static func addCFTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCFTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFTBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDraftShoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFTStems(on root: SCNNode) {
        if root.childNode(withName: "htCFTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFTStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDraftShoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCFTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFTLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDraftShoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCFTBees(on root: SCNNode) {
        if root.childNode(withName: "htCFTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFTBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDraftShoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFTDew(on root: SCNNode) {
        if root.childNode(withName: "htCFTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFTDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDraftShoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCFTGrass(on root: SCNNode) {
        if root.childNode(withName: "htCFTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFTGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDraftShoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCFTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCFTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFTButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDraftShoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCFTStone(on root: SCNNode) {
        if root.childNode(withName: "htCFTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFTStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDraftShoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCFTSoil(on root: SCNNode) {
        if root.childNode(withName: "htCFTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFTSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDraftShoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFTCloth(on root: SCNNode) {
        if root.childNode(withName: "htCFTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFTCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDraftShoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFTBase(on root: SCNNode) {
        if root.childNode(withName: "htCFTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFTBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDraftShoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCFTShadow(on root: SCNNode) {
        if root.childNode(withName: "htCFTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCFTShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDraftShoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDraftShoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
