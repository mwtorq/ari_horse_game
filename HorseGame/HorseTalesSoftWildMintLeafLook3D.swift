import SceneKit
import UIKit

/// Soft HT SoftWildMintLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWildMintLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addWmlBlooms(on: root)
        addWmlStems(on: root)
        addWmlLeaves(on: root)
        addWmlBees(on: root)
        addWmlDew(on: root)
        addWmlGrass(on: root)
        addWmlButterfly(on: root)
        addWmlStone(on: root)
        addWmlSoil(on: root)
        addWmlCloth(on: root)
        addWmlBase(on: root)
        addWmlShadow(on: root)
        polishSoftWildMintLeafMaterials(on: root)
    }

    private static func addWmlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWmlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmlBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWildMintLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmlStems(on root: SCNNode) {
        if root.childNode(withName: "htWmlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmlStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWildMintLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWmlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWmlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmlLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWildMintLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.42)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWmlBees(on root: SCNNode) {
        if root.childNode(withName: "htWmlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmlBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWildMintLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.57)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmlDew(on root: SCNNode) {
        if root.childNode(withName: "htWmlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmlDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWildMintLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.52)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWmlGrass(on root: SCNNode) {
        if root.childNode(withName: "htWmlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmlGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWildMintLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.37)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWmlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWmlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmlButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWildMintLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmlStone(on root: SCNNode) {
        if root.childNode(withName: "htWmlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmlStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWildMintLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.62)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWmlSoil(on root: SCNNode) {
        if root.childNode(withName: "htWmlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmlSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildMintLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmlCloth(on root: SCNNode) {
        if root.childNode(withName: "htWmlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmlCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildMintLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmlBase(on root: SCNNode) {
        if root.childNode(withName: "htWmlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmlBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildMintLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmlShadow(on root: SCNNode) {
        if root.childNode(withName: "htWmlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmlShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildMintLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWildMintLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
