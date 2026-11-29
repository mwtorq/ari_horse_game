import SceneKit
import UIKit

/// Soft HT SoftMint accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMintLook3D {

    static func applyAll(on root: SCNNode) {
        addMntBlooms(on: root)
        addMntStems(on: root)
        addMntLeaves(on: root)
        addMntBees(on: root)
        addMntDew(on: root)
        addMntGrass(on: root)
        addMntButterfly(on: root)
        addMntStone(on: root)
        addMntSoil(on: root)
        addMntCloth(on: root)
        addMntBase(on: root)
        addMntShadow(on: root)
        polishSoftMintMaterials(on: root)
    }

    private static func addMntBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMntBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMntBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMintBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMntStems(on root: SCNNode) {
        if root.childNode(withName: "htMntStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMntStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMintStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMntLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMntLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMntLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMintLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMntBees(on root: SCNNode) {
        if root.childNode(withName: "htMntBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMntBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMintBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMntDew(on root: SCNNode) {
        if root.childNode(withName: "htMntDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMntDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMintDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMntGrass(on root: SCNNode) {
        if root.childNode(withName: "htMntGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMntGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMintGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMntButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMntButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMntButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMintButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMntStone(on root: SCNNode) {
        if root.childNode(withName: "htMntStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMntStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMintStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMntSoil(on root: SCNNode) {
        if root.childNode(withName: "htMntSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMntSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMintSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMntCloth(on root: SCNNode) {
        if root.childNode(withName: "htMntCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMntCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMintCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMntBase(on root: SCNNode) {
        if root.childNode(withName: "htMntBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMntBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMintBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMntShadow(on root: SCNNode) {
        if root.childNode(withName: "htMntShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMntShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMintShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMintMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
