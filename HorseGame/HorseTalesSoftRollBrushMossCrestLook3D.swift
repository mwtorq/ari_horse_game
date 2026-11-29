import SceneKit
import UIKit

/// Soft HT SoftRollBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSQBlooms(on: root)
        addJSQStems(on: root)
        addJSQLeaves(on: root)
        addJSQBees(on: root)
        addJSQDew(on: root)
        addJSQGrass(on: root)
        addJSQButterfly(on: root)
        addJSQStone(on: root)
        addJSQSoil(on: root)
        addJSQCloth(on: root)
        addJSQBase(on: root)
        addJSQShadow(on: root)
        polishSoftRollBrushMossCrestMaterials(on: root)
    }

    private static func addJSQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSQBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSQStems(on root: SCNNode) {
        if root.childNode(withName: "htJSQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSQStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSQLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSQBees(on root: SCNNode) {
        if root.childNode(withName: "htJSQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSQBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSQDew(on root: SCNNode) {
        if root.childNode(withName: "htJSQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSQDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSQGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSQGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSQButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSQStone(on root: SCNNode) {
        if root.childNode(withName: "htJSQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSQStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSQSoil(on root: SCNNode) {
        if root.childNode(withName: "htJSQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSQSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSQCloth(on root: SCNNode) {
        if root.childNode(withName: "htJSQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSQCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSQBase(on root: SCNNode) {
        if root.childNode(withName: "htJSQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSQBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSQShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSQShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRollBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
