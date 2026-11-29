import SceneKit
import UIKit

/// Soft HT SoftLemonMintTuft accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLemonMintTuftLook3D {

    static func applyAll(on root: SCNNode) {
        addLmtBlooms(on: root)
        addLmtStems(on: root)
        addLmtLeaves(on: root)
        addLmtBees(on: root)
        addLmtDew(on: root)
        addLmtGrass(on: root)
        addLmtButterfly(on: root)
        addLmtStone(on: root)
        addLmtSoil(on: root)
        addLmtCloth(on: root)
        addLmtBase(on: root)
        addLmtShadow(on: root)
        polishSoftLemonMintTuftMaterials(on: root)
    }

    private static func addLmtBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLmtBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmtBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLemonMintTuftBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmtStems(on root: SCNNode) {
        if root.childNode(withName: "htLmtStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmtStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLemonMintTuftStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLmtLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLmtLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmtLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLemonMintTuftLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.51)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLmtBees(on root: SCNNode) {
        if root.childNode(withName: "htLmtBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmtBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLemonMintTuftBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmtDew(on root: SCNNode) {
        if root.childNode(withName: "htLmtDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmtDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLemonMintTuftDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.61)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLmtGrass(on root: SCNNode) {
        if root.childNode(withName: "htLmtGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmtGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLemonMintTuftGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.46)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLmtButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLmtButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmtButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLemonMintTuftButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmtStone(on root: SCNNode) {
        if root.childNode(withName: "htLmtStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmtStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLemonMintTuftStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.71)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLmtSoil(on root: SCNNode) {
        if root.childNode(withName: "htLmtSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmtSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonMintTuftSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmtCloth(on root: SCNNode) {
        if root.childNode(withName: "htLmtCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmtCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonMintTuftCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmtBase(on root: SCNNode) {
        if root.childNode(withName: "htLmtBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmtBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonMintTuftBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmtShadow(on root: SCNNode) {
        if root.childNode(withName: "htLmtShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmtShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonMintTuftShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLemonMintTuftMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
