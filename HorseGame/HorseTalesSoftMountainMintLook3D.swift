import SceneKit
import UIKit

/// Soft HT SoftMountainMint accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMountainMintLook3D {

    static func applyAll(on root: SCNNode) {
        addMmnBlooms(on: root)
        addMmnStems(on: root)
        addMmnLeaves(on: root)
        addMmnBees(on: root)
        addMmnDew(on: root)
        addMmnGrass(on: root)
        addMmnButterfly(on: root)
        addMmnStone(on: root)
        addMmnSoil(on: root)
        addMmnCloth(on: root)
        addMmnBase(on: root)
        addMmnShadow(on: root)
        polishSoftMountainMintMaterials(on: root)
    }

    private static func addMmnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMmnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmnBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMountainMintBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmnStems(on root: SCNNode) {
        if root.childNode(withName: "htMmnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmnStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMountainMintStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMmnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMmnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmnLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMountainMintLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMmnBees(on root: SCNNode) {
        if root.childNode(withName: "htMmnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmnBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMountainMintBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmnDew(on root: SCNNode) {
        if root.childNode(withName: "htMmnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmnDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMountainMintDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMmnGrass(on root: SCNNode) {
        if root.childNode(withName: "htMmnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmnGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMountainMintGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMmnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMmnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmnButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMountainMintButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmnStone(on root: SCNNode) {
        if root.childNode(withName: "htMmnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmnStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMountainMintStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMmnSoil(on root: SCNNode) {
        if root.childNode(withName: "htMmnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmnSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMountainMintSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMmnCloth(on root: SCNNode) {
        if root.childNode(withName: "htMmnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmnCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMountainMintCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMmnBase(on root: SCNNode) {
        if root.childNode(withName: "htMmnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmnBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMountainMintBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMmnShadow(on root: SCNNode) {
        if root.childNode(withName: "htMmnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmnShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMountainMintShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMountainMintMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
