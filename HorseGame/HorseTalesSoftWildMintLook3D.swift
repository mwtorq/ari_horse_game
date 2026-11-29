import SceneKit
import UIKit

/// Soft HT SoftWildMint accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWildMintLook3D {

    static func applyAll(on root: SCNNode) {
        addWmnBlooms(on: root)
        addWmnStems(on: root)
        addWmnLeaves(on: root)
        addWmnBees(on: root)
        addWmnDew(on: root)
        addWmnGrass(on: root)
        addWmnButterfly(on: root)
        addWmnStone(on: root)
        addWmnSoil(on: root)
        addWmnCloth(on: root)
        addWmnBase(on: root)
        addWmnShadow(on: root)
        polishSoftWildMintMaterials(on: root)
    }

    private static func addWmnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWmnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmnBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softWildMintBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmnStems(on root: SCNNode) {
        if root.childNode(withName: "htWmnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmnStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softWildMintStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWmnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWmnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmnLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softWildMintLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWmnBees(on root: SCNNode) {
        if root.childNode(withName: "htWmnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmnBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softWildMintBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmnDew(on root: SCNNode) {
        if root.childNode(withName: "htWmnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmnDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softWildMintDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWmnGrass(on root: SCNNode) {
        if root.childNode(withName: "htWmnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmnGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softWildMintGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWmnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWmnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmnButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softWildMintButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmnStone(on root: SCNNode) {
        if root.childNode(withName: "htWmnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmnStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softWildMintStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWmnSoil(on root: SCNNode) {
        if root.childNode(withName: "htWmnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmnSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildMintSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmnCloth(on root: SCNNode) {
        if root.childNode(withName: "htWmnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmnCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildMintCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmnBase(on root: SCNNode) {
        if root.childNode(withName: "htWmnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmnBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildMintBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmnShadow(on root: SCNNode) {
        if root.childNode(withName: "htWmnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmnShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softWildMintShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWildMintMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
