import SceneKit
import UIKit

/// Soft HT SoftStemCellKitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStemCellKitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHZBlooms(on: root)
        addGHZStems(on: root)
        addGHZLeaves(on: root)
        addGHZBees(on: root)
        addGHZDew(on: root)
        addGHZGrass(on: root)
        addGHZButterfly(on: root)
        addGHZStone(on: root)
        addGHZSoil(on: root)
        addGHZCloth(on: root)
        addGHZBase(on: root)
        addGHZShadow(on: root)
        polishSoftStemCellKitBarnMossCrestMaterials(on: root)
    }

    private static func addGHZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStemCellKitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHZStems(on root: SCNNode) {
        if root.childNode(withName: "htGHZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStemCellKitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStemCellKitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHZBees(on root: SCNNode) {
        if root.childNode(withName: "htGHZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStemCellKitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHZDew(on root: SCNNode) {
        if root.childNode(withName: "htGHZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStemCellKitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStemCellKitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStemCellKitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHZStone(on root: SCNNode) {
        if root.childNode(withName: "htGHZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStemCellKitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGHZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStemCellKitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGHZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStemCellKitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHZBase(on root: SCNNode) {
        if root.childNode(withName: "htGHZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStemCellKitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStemCellKitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStemCellKitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
