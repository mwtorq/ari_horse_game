import SceneKit
import UIKit

/// Soft HT SoftDrawBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDrawBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDrwBlooms(on: root)
        addDrwStems(on: root)
        addDrwLeaves(on: root)
        addDrwBees(on: root)
        addDrwDew(on: root)
        addDrwGrass(on: root)
        addDrwButterfly(on: root)
        addDrwStone(on: root)
        addDrwSoil(on: root)
        addDrwCloth(on: root)
        addDrwBase(on: root)
        addDrwShadow(on: root)
        polishSoftDrawBlazingCrestMaterials(on: root)
    }

    private static func addDrwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDrwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDrawBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDrwStems(on root: SCNNode) {
        if root.childNode(withName: "htDrwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDrawBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDrwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDrwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDrawBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDrwBees(on root: SCNNode) {
        if root.childNode(withName: "htDrwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDrawBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDrwDew(on root: SCNNode) {
        if root.childNode(withName: "htDrwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDrawBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDrwGrass(on root: SCNNode) {
        if root.childNode(withName: "htDrwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDrawBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDrwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDrwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDrawBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDrwStone(on root: SCNNode) {
        if root.childNode(withName: "htDrwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDrawBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDrwSoil(on root: SCNNode) {
        if root.childNode(withName: "htDrwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDrawBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDrwCloth(on root: SCNNode) {
        if root.childNode(withName: "htDrwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDrawBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDrwBase(on root: SCNNode) {
        if root.childNode(withName: "htDrwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDrawBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDrwShadow(on root: SCNNode) {
        if root.childNode(withName: "htDrwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDrwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDrawBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDrawBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
