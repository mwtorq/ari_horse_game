import SceneKit
import UIKit

/// Soft HT SoftLemonMint accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLemonMintLook3D {

    static func applyAll(on root: SCNNode) {
        addLmnBlooms(on: root)
        addLmnStems(on: root)
        addLmnLeaves(on: root)
        addLmnBees(on: root)
        addLmnDew(on: root)
        addLmnGrass(on: root)
        addLmnButterfly(on: root)
        addLmnStone(on: root)
        addLmnSoil(on: root)
        addLmnCloth(on: root)
        addLmnBase(on: root)
        addLmnShadow(on: root)
        polishSoftLemonMintMaterials(on: root)
    }

    private static func addLmnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLmnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmnBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLemonMintBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmnStems(on root: SCNNode) {
        if root.childNode(withName: "htLmnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmnStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLemonMintStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLmnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLmnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmnLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLemonMintLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLmnBees(on root: SCNNode) {
        if root.childNode(withName: "htLmnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmnBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLemonMintBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmnDew(on root: SCNNode) {
        if root.childNode(withName: "htLmnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmnDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLemonMintDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLmnGrass(on root: SCNNode) {
        if root.childNode(withName: "htLmnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmnGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLemonMintGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLmnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLmnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmnButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLemonMintButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmnStone(on root: SCNNode) {
        if root.childNode(withName: "htLmnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmnStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLemonMintStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLmnSoil(on root: SCNNode) {
        if root.childNode(withName: "htLmnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmnSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonMintSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmnCloth(on root: SCNNode) {
        if root.childNode(withName: "htLmnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmnCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonMintCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmnBase(on root: SCNNode) {
        if root.childNode(withName: "htLmnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmnBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonMintBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmnShadow(on root: SCNNode) {
        if root.childNode(withName: "htLmnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmnShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonMintShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLemonMintMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
