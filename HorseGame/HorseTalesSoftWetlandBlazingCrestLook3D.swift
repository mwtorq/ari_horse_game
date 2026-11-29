import SceneKit
import UIKit

/// Soft HT SoftWetlandBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWetlandBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWbnBlooms(on: root)
        addWbnStems(on: root)
        addWbnLeaves(on: root)
        addWbnBees(on: root)
        addWbnDew(on: root)
        addWbnGrass(on: root)
        addWbnButterfly(on: root)
        addWbnStone(on: root)
        addWbnSoil(on: root)
        addWbnCloth(on: root)
        addWbnBase(on: root)
        addWbnShadow(on: root)
        polishSoftWetlandBlazingCrestMaterials(on: root)
    }

    private static func addWbnBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWbnBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbnBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWetlandBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbnStems(on root: SCNNode) {
        if root.childNode(withName: "htWbnStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbnStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWetlandBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWbnLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWbnLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbnLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWetlandBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWbnBees(on root: SCNNode) {
        if root.childNode(withName: "htWbnBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbnBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWetlandBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbnDew(on root: SCNNode) {
        if root.childNode(withName: "htWbnDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbnDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWetlandBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWbnGrass(on root: SCNNode) {
        if root.childNode(withName: "htWbnGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbnGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWetlandBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWbnButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWbnButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbnButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWetlandBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWbnStone(on root: SCNNode) {
        if root.childNode(withName: "htWbnStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbnStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWetlandBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWbnSoil(on root: SCNNode) {
        if root.childNode(withName: "htWbnSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbnSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWetlandBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbnCloth(on root: SCNNode) {
        if root.childNode(withName: "htWbnCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbnCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWetlandBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbnBase(on root: SCNNode) {
        if root.childNode(withName: "htWbnBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbnBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWetlandBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWbnShadow(on root: SCNNode) {
        if root.childNode(withName: "htWbnShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWbnShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWetlandBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWetlandBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
