import SceneKit
import UIKit

/// Soft HT SoftVerbena accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVerbenaLook3D {

    static func applyAll(on root: SCNNode) {
        addVrbBlooms(on: root)
        addVrbStems(on: root)
        addVrbLeaves(on: root)
        addVrbBees(on: root)
        addVrbDew(on: root)
        addVrbGrass(on: root)
        addVrbButterfly(on: root)
        addVrbStone(on: root)
        addVrbSoil(on: root)
        addVrbCloth(on: root)
        addVrbBase(on: root)
        addVrbShadow(on: root)
        polishSoftVerbenaMaterials(on: root)
    }

    private static func addVrbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVrbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVrbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softVerbenaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVrbStems(on root: SCNNode) {
        if root.childNode(withName: "htVrbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVrbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softVerbenaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVrbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVrbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVrbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softVerbenaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVrbBees(on root: SCNNode) {
        if root.childNode(withName: "htVrbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVrbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softVerbenaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVrbDew(on root: SCNNode) {
        if root.childNode(withName: "htVrbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVrbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softVerbenaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVrbGrass(on root: SCNNode) {
        if root.childNode(withName: "htVrbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVrbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softVerbenaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVrbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVrbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVrbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softVerbenaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVrbStone(on root: SCNNode) {
        if root.childNode(withName: "htVrbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVrbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softVerbenaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVrbSoil(on root: SCNNode) {
        if root.childNode(withName: "htVrbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVrbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVerbenaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVrbCloth(on root: SCNNode) {
        if root.childNode(withName: "htVrbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVrbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVerbenaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVrbBase(on root: SCNNode) {
        if root.childNode(withName: "htVrbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVrbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVerbenaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVrbShadow(on root: SCNNode) {
        if root.childNode(withName: "htVrbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVrbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softVerbenaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVerbenaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
