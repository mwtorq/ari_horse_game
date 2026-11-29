import SceneKit
import UIKit

/// Soft HT SoftDuneBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDuneBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDncBlooms(on: root)
        addDncStems(on: root)
        addDncLeaves(on: root)
        addDncBees(on: root)
        addDncDew(on: root)
        addDncGrass(on: root)
        addDncButterfly(on: root)
        addDncStone(on: root)
        addDncSoil(on: root)
        addDncCloth(on: root)
        addDncBase(on: root)
        addDncShadow(on: root)
        polishSoftDuneBlazingCrestMaterials(on: root)
    }

    private static func addDncBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDncBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDncBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDuneBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDncStems(on root: SCNNode) {
        if root.childNode(withName: "htDncStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDncStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDuneBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDncLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDncLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDncLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDuneBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDncBees(on root: SCNNode) {
        if root.childNode(withName: "htDncBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDncBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDuneBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDncDew(on root: SCNNode) {
        if root.childNode(withName: "htDncDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDncDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDuneBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDncGrass(on root: SCNNode) {
        if root.childNode(withName: "htDncGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDncGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDuneBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDncButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDncButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDncButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDuneBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDncStone(on root: SCNNode) {
        if root.childNode(withName: "htDncStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDncStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDuneBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDncSoil(on root: SCNNode) {
        if root.childNode(withName: "htDncSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDncSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDuneBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDncCloth(on root: SCNNode) {
        if root.childNode(withName: "htDncCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDncCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDuneBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDncBase(on root: SCNNode) {
        if root.childNode(withName: "htDncBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDncBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDuneBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDncShadow(on root: SCNNode) {
        if root.childNode(withName: "htDncShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDncShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDuneBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDuneBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
