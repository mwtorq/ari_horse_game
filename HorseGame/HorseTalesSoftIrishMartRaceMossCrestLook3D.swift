import SceneKit
import UIKit

/// Soft HT SoftIrishMartRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIrishMartRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMLBlooms(on: root)
        addGMLStems(on: root)
        addGMLLeaves(on: root)
        addGMLBees(on: root)
        addGMLDew(on: root)
        addGMLGrass(on: root)
        addGMLButterfly(on: root)
        addGMLStone(on: root)
        addGMLSoil(on: root)
        addGMLCloth(on: root)
        addGMLBase(on: root)
        addGMLShadow(on: root)
        polishSoftIrishMartRaceMossCrestMaterials(on: root)
    }

    private static func addGMLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softIrishMartRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMLStems(on root: SCNNode) {
        if root.childNode(withName: "htGMLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softIrishMartRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softIrishMartRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMLBees(on root: SCNNode) {
        if root.childNode(withName: "htGMLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softIrishMartRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMLDew(on root: SCNNode) {
        if root.childNode(withName: "htGMLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softIrishMartRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMLGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softIrishMartRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softIrishMartRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMLStone(on root: SCNNode) {
        if root.childNode(withName: "htGMLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softIrishMartRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMLSoil(on root: SCNNode) {
        if root.childNode(withName: "htGMLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIrishMartRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMLCloth(on root: SCNNode) {
        if root.childNode(withName: "htGMLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIrishMartRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMLBase(on root: SCNNode) {
        if root.childNode(withName: "htGMLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIrishMartRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMLShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softIrishMartRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIrishMartRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
