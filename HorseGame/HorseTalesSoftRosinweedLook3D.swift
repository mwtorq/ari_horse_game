import SceneKit
import UIKit

/// Soft HT SoftRosinweed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosinweedLook3D {

    static func applyAll(on root: SCNNode) {
        addRnwBlooms(on: root)
        addRnwStems(on: root)
        addRnwLeaves(on: root)
        addRnwBees(on: root)
        addRnwDew(on: root)
        addRnwGrass(on: root)
        addRnwButterfly(on: root)
        addRnwStone(on: root)
        addRnwSoil(on: root)
        addRnwCloth(on: root)
        addRnwBase(on: root)
        addRnwShadow(on: root)
        polishSoftRosinweedMaterials(on: root)
    }

    private static func addRnwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRnwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosinweedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRnwStems(on root: SCNNode) {
        if root.childNode(withName: "htRnwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosinweedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRnwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRnwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosinweedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRnwBees(on root: SCNNode) {
        if root.childNode(withName: "htRnwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosinweedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRnwDew(on root: SCNNode) {
        if root.childNode(withName: "htRnwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosinweedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRnwGrass(on root: SCNNode) {
        if root.childNode(withName: "htRnwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosinweedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRnwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRnwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosinweedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRnwStone(on root: SCNNode) {
        if root.childNode(withName: "htRnwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosinweedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRnwSoil(on root: SCNNode) {
        if root.childNode(withName: "htRnwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosinweedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRnwCloth(on root: SCNNode) {
        if root.childNode(withName: "htRnwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosinweedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRnwBase(on root: SCNNode) {
        if root.childNode(withName: "htRnwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosinweedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRnwShadow(on root: SCNNode) {
        if root.childNode(withName: "htRnwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRnwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosinweedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosinweedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
