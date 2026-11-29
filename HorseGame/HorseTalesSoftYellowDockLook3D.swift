import SceneKit
import UIKit

/// Soft HT SoftYellowDock accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYellowDockLook3D {

    static func applyAll(on root: SCNNode) {
        addYdkBlooms(on: root)
        addYdkStems(on: root)
        addYdkLeaves(on: root)
        addYdkBees(on: root)
        addYdkDew(on: root)
        addYdkGrass(on: root)
        addYdkButterfly(on: root)
        addYdkStone(on: root)
        addYdkSoil(on: root)
        addYdkCloth(on: root)
        addYdkBase(on: root)
        addYdkShadow(on: root)
        polishSoftYellowDockMaterials(on: root)
    }

    private static func addYdkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYdkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdkBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softYellowDockBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYdkStems(on root: SCNNode) {
        if root.childNode(withName: "htYdkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdkStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softYellowDockStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYdkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYdkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdkLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softYellowDockLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYdkBees(on root: SCNNode) {
        if root.childNode(withName: "htYdkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdkBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softYellowDockBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYdkDew(on root: SCNNode) {
        if root.childNode(withName: "htYdkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdkDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softYellowDockDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYdkGrass(on root: SCNNode) {
        if root.childNode(withName: "htYdkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdkGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softYellowDockGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYdkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYdkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdkButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softYellowDockButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYdkStone(on root: SCNNode) {
        if root.childNode(withName: "htYdkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdkStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softYellowDockStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYdkSoil(on root: SCNNode) {
        if root.childNode(withName: "htYdkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdkSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYellowDockSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYdkCloth(on root: SCNNode) {
        if root.childNode(withName: "htYdkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdkCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYellowDockCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYdkBase(on root: SCNNode) {
        if root.childNode(withName: "htYdkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdkBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYellowDockBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYdkShadow(on root: SCNNode) {
        if root.childNode(withName: "htYdkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdkShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softYellowDockShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYellowDockMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
