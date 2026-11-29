import SceneKit
import UIKit

/// Soft HT SoftDaikon accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDaikonLook3D {

    static func applyAll(on root: SCNNode) {
        addSdkBlooms(on: root)
        addSdkStems(on: root)
        addSdkLeaves(on: root)
        addSdkBees(on: root)
        addSdkDew(on: root)
        addSdkGrass(on: root)
        addSdkButterfly(on: root)
        addSdkStone(on: root)
        addSdkSoil(on: root)
        addSdkCloth(on: root)
        addSdkBase(on: root)
        addSdkShadow(on: root)
        polishSoftDaikonMaterials(on: root)
    }

    private static func addSdkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSdkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdkBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDaikonBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdkStems(on root: SCNNode) {
        if root.childNode(withName: "htSdkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdkStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDaikonStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSdkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSdkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdkLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDaikonLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSdkBees(on root: SCNNode) {
        if root.childNode(withName: "htSdkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdkBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDaikonBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdkDew(on root: SCNNode) {
        if root.childNode(withName: "htSdkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdkDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDaikonDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSdkGrass(on root: SCNNode) {
        if root.childNode(withName: "htSdkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdkGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDaikonGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSdkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSdkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdkButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDaikonButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdkStone(on root: SCNNode) {
        if root.childNode(withName: "htSdkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdkStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDaikonStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSdkSoil(on root: SCNNode) {
        if root.childNode(withName: "htSdkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdkSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDaikonSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdkCloth(on root: SCNNode) {
        if root.childNode(withName: "htSdkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdkCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDaikonCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdkBase(on root: SCNNode) {
        if root.childNode(withName: "htSdkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdkBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDaikonBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdkShadow(on root: SCNNode) {
        if root.childNode(withName: "htSdkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdkShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDaikonShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDaikonMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
