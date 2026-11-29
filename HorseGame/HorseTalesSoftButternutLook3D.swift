import SceneKit
import UIKit

/// Soft HT SoftButternut accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButternutLook3D {

    static func applyAll(on root: SCNNode) {{

        addBtnBlooms(on: root)
        addBtnStems(on: root)
        addBtnLeaves(on: root)
        addBtnBees(on: root)
        addBtnDew(on: root)
        addBtnGrass(on: root)
        addBtnButterfly(on: root)
        addBtnStone(on: root)
        addBtnSoil(on: root)
        addBtnCloth(on: root)
        addBtnBase(on: root)
        addBtnShadow(on: root)
        polishSoftButternutMaterials(on: root)
    }

    private static func addBtnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBtnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtnBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softButternutBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtnStems(on root: SCNNode) {
        if root.childNode(withName: "htBtnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtnStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softButternutStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBtnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBtnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtnLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softButternutLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBtnBees(on root: SCNNode) {
        if root.childNode(withName: "htBtnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtnBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softButternutBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtnDew(on root: SCNNode) {
        if root.childNode(withName: "htBtnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtnDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softButternutDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBtnGrass(on root: SCNNode) {
        if root.childNode(withName: "htBtnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtnGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softButternutGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBtnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBtnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtnButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softButternutButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtnStone(on root: SCNNode) {
        if root.childNode(withName: "htBtnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtnStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softButternutStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBtnSoil(on root: SCNNode) {
        if root.childNode(withName: "htBtnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtnSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softButternutSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtnCloth(on root: SCNNode) {
        if root.childNode(withName: "htBtnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtnCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softButternutCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtnBase(on root: SCNNode) {
        if root.childNode(withName: "htBtnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtnBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softButternutBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtnShadow(on root: SCNNode) {
        if root.childNode(withName: "htBtnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtnShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softButternutShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButternutMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
