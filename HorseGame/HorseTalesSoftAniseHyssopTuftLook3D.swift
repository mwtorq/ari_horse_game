import SceneKit
import UIKit

/// Soft HT SoftAniseHyssopTuft accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAniseHyssopTuftLook3D {

    static func applyAll(on root: SCNNode) {
        addAhuBlooms(on: root)
        addAhuStems(on: root)
        addAhuLeaves(on: root)
        addAhuBees(on: root)
        addAhuDew(on: root)
        addAhuGrass(on: root)
        addAhuButterfly(on: root)
        addAhuStone(on: root)
        addAhuSoil(on: root)
        addAhuCloth(on: root)
        addAhuBase(on: root)
        addAhuShadow(on: root)
        polishSoftAniseHyssopTuftMaterials(on: root)
    }

    private static func addAhuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAhuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhuBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAniseHyssopTuftBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhuStems(on root: SCNNode) {
        if root.childNode(withName: "htAhuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhuStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAniseHyssopTuftStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAhuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAhuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhuLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAniseHyssopTuftLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.56)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAhuBees(on root: SCNNode) {
        if root.childNode(withName: "htAhuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhuBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAniseHyssopTuftBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhuDew(on root: SCNNode) {
        if root.childNode(withName: "htAhuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhuDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAniseHyssopTuftDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.66)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAhuGrass(on root: SCNNode) {
        if root.childNode(withName: "htAhuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhuGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAniseHyssopTuftGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.51)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAhuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAhuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhuButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAniseHyssopTuftButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.76)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhuStone(on root: SCNNode) {
        if root.childNode(withName: "htAhuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhuStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAniseHyssopTuftStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.76)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAhuSoil(on root: SCNNode) {
        if root.childNode(withName: "htAhuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhuSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseHyssopTuftSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhuCloth(on root: SCNNode) {
        if root.childNode(withName: "htAhuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhuCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseHyssopTuftCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhuBase(on root: SCNNode) {
        if root.childNode(withName: "htAhuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhuBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseHyssopTuftBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhuShadow(on root: SCNNode) {
        if root.childNode(withName: "htAhuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhuShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseHyssopTuftShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAniseHyssopTuftMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
