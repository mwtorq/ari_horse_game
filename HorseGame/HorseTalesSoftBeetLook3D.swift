import SceneKit
import UIKit

/// Soft HT SoftBeet accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeetLook3D {

    static func applyAll(on root: SCNNode) {
        addBetBlooms(on: root)
        addBetStems(on: root)
        addBetLeaves(on: root)
        addBetBees(on: root)
        addBetDew(on: root)
        addBetGrass(on: root)
        addBetButterfly(on: root)
        addBetStone(on: root)
        addBetSoil(on: root)
        addBetCloth(on: root)
        addBetBase(on: root)
        addBetShadow(on: root)
        polishSoftBeetMaterials(on: root)
    }

    private static func addBetBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBetBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBetBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeetBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBetStems(on root: SCNNode) {
        if root.childNode(withName: "htBetStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBetStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeetStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBetLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBetLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBetLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeetLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBetBees(on root: SCNNode) {
        if root.childNode(withName: "htBetBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBetBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeetBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBetDew(on root: SCNNode) {
        if root.childNode(withName: "htBetDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBetDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeetDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBetGrass(on root: SCNNode) {
        if root.childNode(withName: "htBetGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBetGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeetGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBetButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBetButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBetButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeetButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBetStone(on root: SCNNode) {
        if root.childNode(withName: "htBetStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBetStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeetStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBetSoil(on root: SCNNode) {
        if root.childNode(withName: "htBetSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBetSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeetSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBetCloth(on root: SCNNode) {
        if root.childNode(withName: "htBetCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBetCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeetCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBetBase(on root: SCNNode) {
        if root.childNode(withName: "htBetBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBetBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeetBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBetShadow(on root: SCNNode) {
        if root.childNode(withName: "htBetShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBetShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeetShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeetMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
