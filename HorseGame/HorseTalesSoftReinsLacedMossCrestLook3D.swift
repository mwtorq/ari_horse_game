import SceneKit
import UIKit

/// Soft HT SoftReinsLacedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinsLacedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJCBlooms(on: root)
        addFJCStems(on: root)
        addFJCLeaves(on: root)
        addFJCBees(on: root)
        addFJCDew(on: root)
        addFJCGrass(on: root)
        addFJCButterfly(on: root)
        addFJCStone(on: root)
        addFJCSoil(on: root)
        addFJCCloth(on: root)
        addFJCBase(on: root)
        addFJCShadow(on: root)
        polishSoftReinsLacedMossCrestMaterials(on: root)
    }

    private static func addFJCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinsLacedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJCStems(on root: SCNNode) {
        if root.childNode(withName: "htFJCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinsLacedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinsLacedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJCBees(on root: SCNNode) {
        if root.childNode(withName: "htFJCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinsLacedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJCDew(on root: SCNNode) {
        if root.childNode(withName: "htFJCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinsLacedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJCGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinsLacedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinsLacedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJCStone(on root: SCNNode) {
        if root.childNode(withName: "htFJCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinsLacedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJCSoil(on root: SCNNode) {
        if root.childNode(withName: "htFJCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinsLacedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJCCloth(on root: SCNNode) {
        if root.childNode(withName: "htFJCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinsLacedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJCBase(on root: SCNNode) {
        if root.childNode(withName: "htFJCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinsLacedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJCShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinsLacedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinsLacedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
