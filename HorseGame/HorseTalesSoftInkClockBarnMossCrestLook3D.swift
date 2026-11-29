import SceneKit
import UIKit

/// Soft HT SoftInkClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLQBlooms(on: root)
        addJLQStems(on: root)
        addJLQLeaves(on: root)
        addJLQBees(on: root)
        addJLQDew(on: root)
        addJLQGrass(on: root)
        addJLQButterfly(on: root)
        addJLQStone(on: root)
        addJLQSoil(on: root)
        addJLQCloth(on: root)
        addJLQBase(on: root)
        addJLQShadow(on: root)
        polishSoftInkClockBarnMossCrestMaterials(on: root)
    }

    private static func addJLQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLQStems(on root: SCNNode) {
        if root.childNode(withName: "htJLQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLQBees(on root: SCNNode) {
        if root.childNode(withName: "htJLQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLQDew(on root: SCNNode) {
        if root.childNode(withName: "htJLQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLQStone(on root: SCNNode) {
        if root.childNode(withName: "htJLQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJLQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softInkClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJLQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softInkClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLQBase(on root: SCNNode) {
        if root.childNode(withName: "htJLQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softInkClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softInkClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
