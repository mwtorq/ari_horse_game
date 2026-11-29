import SceneKit
import UIKit

/// Soft HT SoftShowHarnessMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShowHarnessMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBYRBlooms(on: root)
        addBYRStems(on: root)
        addBYRLeaves(on: root)
        addBYRBees(on: root)
        addBYRDew(on: root)
        addBYRGrass(on: root)
        addBYRButterfly(on: root)
        addBYRStone(on: root)
        addBYRSoil(on: root)
        addBYRCloth(on: root)
        addBYRBase(on: root)
        addBYRShadow(on: root)
        polishSoftShowHarnessMossCrestMaterials(on: root)
    }

    private static func addBYRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBYRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYRBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShowHarnessMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYRStems(on root: SCNNode) {
        if root.childNode(withName: "htBYRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYRStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShowHarnessMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBYRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYRLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShowHarnessMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBYRBees(on root: SCNNode) {
        if root.childNode(withName: "htBYRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYRBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShowHarnessMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYRDew(on root: SCNNode) {
        if root.childNode(withName: "htBYRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYRDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShowHarnessMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBYRGrass(on root: SCNNode) {
        if root.childNode(withName: "htBYRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYRGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShowHarnessMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBYRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBYRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYRButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShowHarnessMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBYRStone(on root: SCNNode) {
        if root.childNode(withName: "htBYRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYRStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShowHarnessMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBYRSoil(on root: SCNNode) {
        if root.childNode(withName: "htBYRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYRSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShowHarnessMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYRCloth(on root: SCNNode) {
        if root.childNode(withName: "htBYRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYRCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShowHarnessMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYRBase(on root: SCNNode) {
        if root.childNode(withName: "htBYRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYRBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShowHarnessMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBYRShadow(on root: SCNNode) {
        if root.childNode(withName: "htBYRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBYRShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShowHarnessMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShowHarnessMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
