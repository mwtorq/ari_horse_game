import SceneKit
import UIKit

/// Soft HT CardinalMint accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCardinalMintLook3D {

    static func applyAll(on root: SCNNode) {
        addCmtBlooms(on: root)
        addCmtStems(on: root)
        addCmtLeaves(on: root)
        addCmtBees(on: root)
        addCmtDew(on: root)
        addCmtGrass(on: root)
        addCmtButterfly(on: root)
        addCmtStone(on: root)
        addCmtSoil(on: root)
        addCmtCloth(on: root)
        addCmtBase(on: root)
        addCmtShadow(on: root)
        polishCardinalMintMaterials(on: root)
    }

    private static func addCmtBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCmtBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmtBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.cardinalMintBloom(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.2, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmtStems(on root: SCNNode) {
        if root.childNode(withName: "htCmtStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmtStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.cardinalMintStem(index: i)
            st.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.1, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmtLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCmtLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmtLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.cardinalMintLeaf(index: i)
            l.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.23, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCmtBees(on root: SCNNode) {
        if root.childNode(withName: "htCmtBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmtBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.cardinalMintBee(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.12, 0.3, p.z + -0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmtDew(on root: SCNNode) {
        if root.childNode(withName: "htCmtDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmtDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.cardinalMintDew(index: i)
            d.position = SCNVector3(p.x + 0.7 + Float(i) * 0.08, 0.11, p.z + -0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCmtGrass(on root: SCNNode) {
        if root.childNode(withName: "htCmtGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmtGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.cardinalMintGrass(index: i)
            g.position = SCNVector3(p.x + 0.55 + Float(i) * 0.1, 0.22, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCmtButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCmtButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmtButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.cardinalMintButterfly(index: i)
            b.position = SCNVector3(p.x + 0.8 + Float(i) * 0.2, 0.36, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmtStone(on root: SCNNode) {
        if root.childNode(withName: "htCmtStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmtStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.cardinalMintStone(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmtSoil(on root: SCNNode) {
        if root.childNode(withName: "htCmtSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmtSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let so = GeometryKit3D.cardinalMintSoil()
        so.position = SCNVector3(p.x + 0.8, 0.03, p.z + -0.35)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addCmtCloth(on root: SCNNode) {
        if root.childNode(withName: "htCmtCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmtCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.cardinalMintCloth()
        c.position = SCNVector3(p.x + 0.8, 0.04, p.z + -0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addCmtBase(on root: SCNNode) {
        if root.childNode(withName: "htCmtBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmtBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.cardinalMintBase()
        b.position = SCNVector3(p.x + 0.8, 0.01, p.z + -0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addCmtShadow(on root: SCNNode) {
        if root.childNode(withName: "htCmtShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmtShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.cardinalMintShadow()
        sh.position = SCNVector3(p.x + 0.8, 0.005, p.z + -0.35)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishCardinalMintMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
