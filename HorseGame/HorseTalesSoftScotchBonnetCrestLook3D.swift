import SceneKit
import UIKit

/// Soft HT SoftScotchBonnetCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScotchBonnetCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSccBlooms(on: root)
        addSccStems(on: root)
        addSccLeaves(on: root)
        addSccBees(on: root)
        addSccDew(on: root)
        addSccGrass(on: root)
        addSccButterfly(on: root)
        addSccStone(on: root)
        addSccSoil(on: root)
        addSccCloth(on: root)
        addSccBase(on: root)
        addSccShadow(on: root)
        polishSoftScotchBonnetCrestMaterials(on: root)
    }

    private static func addSccBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSccBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSccBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softScotchBonnetCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSccStems(on root: SCNNode) {
        if root.childNode(withName: "htSccStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSccStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softScotchBonnetCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSccLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSccLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSccLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softScotchBonnetCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSccBees(on root: SCNNode) {
        if root.childNode(withName: "htSccBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSccBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softScotchBonnetCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSccDew(on root: SCNNode) {
        if root.childNode(withName: "htSccDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSccDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softScotchBonnetCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSccGrass(on root: SCNNode) {
        if root.childNode(withName: "htSccGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSccGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softScotchBonnetCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSccButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSccButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSccButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softScotchBonnetCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSccStone(on root: SCNNode) {
        if root.childNode(withName: "htSccStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSccStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softScotchBonnetCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSccSoil(on root: SCNNode) {
        if root.childNode(withName: "htSccSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSccSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScotchBonnetCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSccCloth(on root: SCNNode) {
        if root.childNode(withName: "htSccCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSccCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScotchBonnetCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSccBase(on root: SCNNode) {
        if root.childNode(withName: "htSccBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSccBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScotchBonnetCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSccShadow(on root: SCNNode) {
        if root.childNode(withName: "htSccShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSccShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softScotchBonnetCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScotchBonnetCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
