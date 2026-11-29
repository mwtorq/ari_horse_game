import SceneKit
import UIKit

/// Soft HT SoftSaddleFleeceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleFleeceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPZBlooms(on: root)
        addHPZStems(on: root)
        addHPZLeaves(on: root)
        addHPZBees(on: root)
        addHPZDew(on: root)
        addHPZGrass(on: root)
        addHPZButterfly(on: root)
        addHPZStone(on: root)
        addHPZSoil(on: root)
        addHPZCloth(on: root)
        addHPZBase(on: root)
        addHPZShadow(on: root)
        polishSoftSaddleFleeceMossCrestMaterials(on: root)
    }

    private static func addHPZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleFleeceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPZStems(on root: SCNNode) {
        if root.childNode(withName: "htHPZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleFleeceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleFleeceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPZBees(on root: SCNNode) {
        if root.childNode(withName: "htHPZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleFleeceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPZDew(on root: SCNNode) {
        if root.childNode(withName: "htHPZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleFleeceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPZGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleFleeceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleFleeceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPZStone(on root: SCNNode) {
        if root.childNode(withName: "htHPZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleFleeceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPZSoil(on root: SCNNode) {
        if root.childNode(withName: "htHPZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSaddleFleeceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPZCloth(on root: SCNNode) {
        if root.childNode(withName: "htHPZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSaddleFleeceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPZBase(on root: SCNNode) {
        if root.childNode(withName: "htHPZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSaddleFleeceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPZShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSaddleFleeceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleFleeceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
