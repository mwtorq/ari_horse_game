import SceneKit
import UIKit

/// Soft HT SoftCatnipTuft accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCatnipTuftLook3D {

    static func applyAll(on root: SCNNode) {
        addCntBlooms(on: root)
        addCntStems(on: root)
        addCntLeaves(on: root)
        addCntBees(on: root)
        addCntDew(on: root)
        addCntGrass(on: root)
        addCntButterfly(on: root)
        addCntStone(on: root)
        addCntSoil(on: root)
        addCntCloth(on: root)
        addCntBase(on: root)
        addCntShadow(on: root)
        polishSoftCatnipTuftMaterials(on: root)
    }

    private static func addCntBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCntBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCntBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCatnipTuftBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCntStems(on root: SCNNode) {
        if root.childNode(withName: "htCntStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCntStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCatnipTuftStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCntLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCntLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCntLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCatnipTuftLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.48)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCntBees(on root: SCNNode) {
        if root.childNode(withName: "htCntBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCntBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCatnipTuftBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCntDew(on root: SCNNode) {
        if root.childNode(withName: "htCntDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCntDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCatnipTuftDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.58)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCntGrass(on root: SCNNode) {
        if root.childNode(withName: "htCntGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCntGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCatnipTuftGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.43)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCntButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCntButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCntButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCatnipTuftButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCntStone(on root: SCNNode) {
        if root.childNode(withName: "htCntStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCntStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCatnipTuftStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.68)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCntSoil(on root: SCNNode) {
        if root.childNode(withName: "htCntSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCntSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatnipTuftSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCntCloth(on root: SCNNode) {
        if root.childNode(withName: "htCntCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCntCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatnipTuftCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCntBase(on root: SCNNode) {
        if root.childNode(withName: "htCntBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCntBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatnipTuftBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCntShadow(on root: SCNNode) {
        if root.childNode(withName: "htCntShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCntShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatnipTuftShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCatnipTuftMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
