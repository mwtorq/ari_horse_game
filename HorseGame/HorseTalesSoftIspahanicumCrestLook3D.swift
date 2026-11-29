import SceneKit
import UIKit

/// Soft HT SoftIspahanicumCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIspahanicumCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAkkBlooms(on: root)
        addAkkStems(on: root)
        addAkkLeaves(on: root)
        addAkkBees(on: root)
        addAkkDew(on: root)
        addAkkGrass(on: root)
        addAkkButterfly(on: root)
        addAkkStone(on: root)
        addAkkSoil(on: root)
        addAkkCloth(on: root)
        addAkkBase(on: root)
        addAkkShadow(on: root)
        polishSoftIspahanicumCrestMaterials(on: root)
    }

    private static func addAkkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAkkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkkBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softIspahanicumCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAkkStems(on root: SCNNode) {
        if root.childNode(withName: "htAkkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkkStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softIspahanicumCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAkkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAkkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkkLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softIspahanicumCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAkkBees(on root: SCNNode) {
        if root.childNode(withName: "htAkkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkkBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softIspahanicumCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAkkDew(on root: SCNNode) {
        if root.childNode(withName: "htAkkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkkDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softIspahanicumCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAkkGrass(on root: SCNNode) {
        if root.childNode(withName: "htAkkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkkGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softIspahanicumCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAkkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAkkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkkButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softIspahanicumCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAkkStone(on root: SCNNode) {
        if root.childNode(withName: "htAkkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkkStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softIspahanicumCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAkkSoil(on root: SCNNode) {
        if root.childNode(withName: "htAkkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkkSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIspahanicumCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAkkCloth(on root: SCNNode) {
        if root.childNode(withName: "htAkkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkkCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIspahanicumCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAkkBase(on root: SCNNode) {
        if root.childNode(withName: "htAkkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkkBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIspahanicumCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAkkShadow(on root: SCNNode) {
        if root.childNode(withName: "htAkkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAkkShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softIspahanicumCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIspahanicumCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
