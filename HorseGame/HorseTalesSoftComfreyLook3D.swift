import SceneKit
import UIKit

/// Soft HT SoftComfrey accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftComfreyLook3D {

    static func applyAll(on root: SCNNode) {
        addCmfBlooms(on: root)
        addCmfStems(on: root)
        addCmfLeaves(on: root)
        addCmfBees(on: root)
        addCmfDew(on: root)
        addCmfGrass(on: root)
        addCmfButterfly(on: root)
        addCmfStone(on: root)
        addCmfSoil(on: root)
        addCmfCloth(on: root)
        addCmfBase(on: root)
        addCmfShadow(on: root)
        polishSoftComfreyMaterials(on: root)
    }

    private static func addCmfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCmfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmfBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softComfreyBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmfStems(on root: SCNNode) {
        if root.childNode(withName: "htCmfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmfStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softComfreyStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCmfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmfLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softComfreyLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCmfBees(on root: SCNNode) {
        if root.childNode(withName: "htCmfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmfBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softComfreyBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmfDew(on root: SCNNode) {
        if root.childNode(withName: "htCmfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmfDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softComfreyDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCmfGrass(on root: SCNNode) {
        if root.childNode(withName: "htCmfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmfGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softComfreyGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCmfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCmfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmfButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softComfreyButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmfStone(on root: SCNNode) {
        if root.childNode(withName: "htCmfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmfStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softComfreyStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmfSoil(on root: SCNNode) {
        if root.childNode(withName: "htCmfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmfSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softComfreySoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmfCloth(on root: SCNNode) {
        if root.childNode(withName: "htCmfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmfCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softComfreyCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmfBase(on root: SCNNode) {
        if root.childNode(withName: "htCmfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmfBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softComfreyBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmfShadow(on root: SCNNode) {
        if root.childNode(withName: "htCmfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmfShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softComfreyShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftComfreyMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
