import SceneKit
import UIKit

/// Soft HT SoftStalagmiteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStalagmiteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYsjBlooms(on: root)
        addYsjStems(on: root)
        addYsjLeaves(on: root)
        addYsjBees(on: root)
        addYsjDew(on: root)
        addYsjGrass(on: root)
        addYsjButterfly(on: root)
        addYsjStone(on: root)
        addYsjSoil(on: root)
        addYsjCloth(on: root)
        addYsjBase(on: root)
        addYsjShadow(on: root)
        polishSoftStalagmiteMossCrestMaterials(on: root)
    }

    private static func addYsjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYsjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsjBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStalagmiteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYsjStems(on root: SCNNode) {
        if root.childNode(withName: "htYsjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsjStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStalagmiteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYsjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYsjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsjLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStalagmiteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYsjBees(on root: SCNNode) {
        if root.childNode(withName: "htYsjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsjBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStalagmiteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYsjDew(on root: SCNNode) {
        if root.childNode(withName: "htYsjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsjDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStalagmiteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYsjGrass(on root: SCNNode) {
        if root.childNode(withName: "htYsjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsjGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStalagmiteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYsjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYsjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsjButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStalagmiteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYsjStone(on root: SCNNode) {
        if root.childNode(withName: "htYsjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsjStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStalagmiteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYsjSoil(on root: SCNNode) {
        if root.childNode(withName: "htYsjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsjSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStalagmiteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYsjCloth(on root: SCNNode) {
        if root.childNode(withName: "htYsjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsjCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStalagmiteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYsjBase(on root: SCNNode) {
        if root.childNode(withName: "htYsjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsjBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStalagmiteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYsjShadow(on root: SCNNode) {
        if root.childNode(withName: "htYsjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYsjShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStalagmiteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStalagmiteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
