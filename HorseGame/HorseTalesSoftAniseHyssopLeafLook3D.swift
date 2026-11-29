import SceneKit
import UIKit

/// Soft HT SoftAniseHyssopLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAniseHyssopLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addAhlBlooms(on: root)
        addAhlStems(on: root)
        addAhlLeaves(on: root)
        addAhlBees(on: root)
        addAhlDew(on: root)
        addAhlGrass(on: root)
        addAhlButterfly(on: root)
        addAhlStone(on: root)
        addAhlSoil(on: root)
        addAhlCloth(on: root)
        addAhlBase(on: root)
        addAhlShadow(on: root)
        polishSoftAniseHyssopLeafMaterials(on: root)
    }

    private static func addAhlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAhlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhlBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAniseHyssopLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhlStems(on root: SCNNode) {
        if root.childNode(withName: "htAhlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhlStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAniseHyssopLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAhlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAhlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhlLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAniseHyssopLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAhlBees(on root: SCNNode) {
        if root.childNode(withName: "htAhlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhlBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAniseHyssopLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.60)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhlDew(on root: SCNNode) {
        if root.childNode(withName: "htAhlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhlDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAniseHyssopLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAhlGrass(on root: SCNNode) {
        if root.childNode(withName: "htAhlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhlGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAniseHyssopLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.40)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAhlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAhlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhlButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAniseHyssopLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAhlStone(on root: SCNNode) {
        if root.childNode(withName: "htAhlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhlStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAniseHyssopLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAhlSoil(on root: SCNNode) {
        if root.childNode(withName: "htAhlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhlSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseHyssopLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhlCloth(on root: SCNNode) {
        if root.childNode(withName: "htAhlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhlCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseHyssopLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhlBase(on root: SCNNode) {
        if root.childNode(withName: "htAhlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhlBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseHyssopLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAhlShadow(on root: SCNNode) {
        if root.childNode(withName: "htAhlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAhlShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseHyssopLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAniseHyssopLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
