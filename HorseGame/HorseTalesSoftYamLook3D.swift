import SceneKit
import UIKit

/// Soft HT SoftYam accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYamLook3D {

    static func applyAll(on root: SCNNode) {
        addYamBlooms(on: root)
        addYamStems(on: root)
        addYamLeaves(on: root)
        addYamBees(on: root)
        addYamDew(on: root)
        addYamGrass(on: root)
        addYamButterfly(on: root)
        addYamStone(on: root)
        addYamSoil(on: root)
        addYamCloth(on: root)
        addYamBase(on: root)
        addYamShadow(on: root)
        polishSoftYamMaterials(on: root)
    }

    private static func addYamBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYamBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYamBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softYamBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYamStems(on root: SCNNode) {
        if root.childNode(withName: "htYamStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYamStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softYamStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYamLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYamLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYamLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softYamLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYamBees(on root: SCNNode) {
        if root.childNode(withName: "htYamBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYamBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softYamBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYamDew(on root: SCNNode) {
        if root.childNode(withName: "htYamDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYamDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softYamDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYamGrass(on root: SCNNode) {
        if root.childNode(withName: "htYamGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYamGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softYamGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYamButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYamButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYamButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softYamButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYamStone(on root: SCNNode) {
        if root.childNode(withName: "htYamStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYamStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softYamStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYamSoil(on root: SCNNode) {
        if root.childNode(withName: "htYamSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYamSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYamSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYamCloth(on root: SCNNode) {
        if root.childNode(withName: "htYamCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYamCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYamCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYamBase(on root: SCNNode) {
        if root.childNode(withName: "htYamBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYamBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYamBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYamShadow(on root: SCNNode) {
        if root.childNode(withName: "htYamShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYamShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYamShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYamMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
