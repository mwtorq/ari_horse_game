import SceneKit
import UIKit

/// Soft HT SoftCucumber accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCucumberLook3D {

    static func applyAll(on root: SCNNode) {
        addScuBlooms(on: root)
        addScuStems(on: root)
        addScuLeaves(on: root)
        addScuBees(on: root)
        addScuDew(on: root)
        addScuGrass(on: root)
        addScuButterfly(on: root)
        addScuStone(on: root)
        addScuSoil(on: root)
        addScuCloth(on: root)
        addScuBase(on: root)
        addScuShadow(on: root)
        polishSoftCucumberMaterials(on: root)
    }

    private static func addScuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htScuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScuBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCucumberBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScuStems(on root: SCNNode) {
        if root.childNode(withName: "htScuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScuStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCucumberStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htScuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScuLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCucumberLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addScuBees(on root: SCNNode) {
        if root.childNode(withName: "htScuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScuBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCucumberBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScuDew(on root: SCNNode) {
        if root.childNode(withName: "htScuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScuDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCucumberDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addScuGrass(on root: SCNNode) {
        if root.childNode(withName: "htScuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScuGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCucumberGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addScuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htScuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScuButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCucumberButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addScuStone(on root: SCNNode) {
        if root.childNode(withName: "htScuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScuStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCucumberStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addScuSoil(on root: SCNNode) {
        if root.childNode(withName: "htScuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScuSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCucumberSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScuCloth(on root: SCNNode) {
        if root.childNode(withName: "htScuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScuCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCucumberCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScuBase(on root: SCNNode) {
        if root.childNode(withName: "htScuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScuBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCucumberBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addScuShadow(on root: SCNNode) {
        if root.childNode(withName: "htScuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htScuShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCucumberShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCucumberMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
