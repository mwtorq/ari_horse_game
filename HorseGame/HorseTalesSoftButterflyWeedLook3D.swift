import SceneKit
import UIKit

/// Soft HT SoftButterflyWeed accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftButterflyWeedLook3D {

    static func applyAll(on root: SCNNode) {
        addBwdBlooms(on: root)
        addBwdStems(on: root)
        addBwdLeaves(on: root)
        addBwdBees(on: root)
        addBwdDew(on: root)
        addBwdGrass(on: root)
        addBwdButterfly(on: root)
        addBwdStone(on: root)
        addBwdSoil(on: root)
        addBwdCloth(on: root)
        addBwdBase(on: root)
        addBwdShadow(on: root)
        polishSoftButterflyWeedMaterials(on: root)
    }

    private static func addBwdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBwdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwdBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softButterflyWeedBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBwdStems(on root: SCNNode) {
        if root.childNode(withName: "htBwdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwdStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softButterflyWeedStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBwdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBwdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwdLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softButterflyWeedLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBwdBees(on root: SCNNode) {
        if root.childNode(withName: "htBwdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwdBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softButterflyWeedBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBwdDew(on root: SCNNode) {
        if root.childNode(withName: "htBwdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwdDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softButterflyWeedDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBwdGrass(on root: SCNNode) {
        if root.childNode(withName: "htBwdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwdGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softButterflyWeedGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBwdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBwdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwdButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softButterflyWeedButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBwdStone(on root: SCNNode) {
        if root.childNode(withName: "htBwdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwdStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softButterflyWeedStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBwdSoil(on root: SCNNode) {
        if root.childNode(withName: "htBwdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwdSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softButterflyWeedSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBwdCloth(on root: SCNNode) {
        if root.childNode(withName: "htBwdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwdCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softButterflyWeedCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBwdBase(on root: SCNNode) {
        if root.childNode(withName: "htBwdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwdBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softButterflyWeedBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBwdShadow(on root: SCNNode) {
        if root.childNode(withName: "htBwdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwdShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softButterflyWeedShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftButterflyWeedMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
