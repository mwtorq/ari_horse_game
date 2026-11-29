import SceneKit
import UIKit

/// Soft HT SoftGrainMoistureMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainMoistureMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUJBlooms(on: root)
        addGUJStems(on: root)
        addGUJLeaves(on: root)
        addGUJBees(on: root)
        addGUJDew(on: root)
        addGUJGrass(on: root)
        addGUJButterfly(on: root)
        addGUJStone(on: root)
        addGUJSoil(on: root)
        addGUJCloth(on: root)
        addGUJBase(on: root)
        addGUJShadow(on: root)
        polishSoftGrainMoistureMossCrestMaterials(on: root)
    }

    private static func addGUJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainMoistureMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUJStems(on root: SCNNode) {
        if root.childNode(withName: "htGUJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainMoistureMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainMoistureMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUJBees(on root: SCNNode) {
        if root.childNode(withName: "htGUJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainMoistureMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUJDew(on root: SCNNode) {
        if root.childNode(withName: "htGUJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainMoistureMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUJGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainMoistureMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainMoistureMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUJStone(on root: SCNNode) {
        if root.childNode(withName: "htGUJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainMoistureMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUJSoil(on root: SCNNode) {
        if root.childNode(withName: "htGUJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGrainMoistureMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUJCloth(on root: SCNNode) {
        if root.childNode(withName: "htGUJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGrainMoistureMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUJBase(on root: SCNNode) {
        if root.childNode(withName: "htGUJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGrainMoistureMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUJShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGrainMoistureMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainMoistureMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
