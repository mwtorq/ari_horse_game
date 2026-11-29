import SceneKit
import UIKit

/// Soft HT SoftCommonRushCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCommonRushCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNggBlooms(on: root)
        addNggStems(on: root)
        addNggLeaves(on: root)
        addNggBees(on: root)
        addNggDew(on: root)
        addNggGrass(on: root)
        addNggButterfly(on: root)
        addNggStone(on: root)
        addNggSoil(on: root)
        addNggCloth(on: root)
        addNggBase(on: root)
        addNggShadow(on: root)
        polishSoftCommonRushCrestMaterials(on: root)
    }

    private static func addNggBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNggBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNggBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCommonRushCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNggStems(on root: SCNNode) {
        if root.childNode(withName: "htNggStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNggStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCommonRushCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNggLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNggLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNggLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCommonRushCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNggBees(on root: SCNNode) {
        if root.childNode(withName: "htNggBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNggBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCommonRushCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNggDew(on root: SCNNode) {
        if root.childNode(withName: "htNggDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNggDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCommonRushCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNggGrass(on root: SCNNode) {
        if root.childNode(withName: "htNggGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNggGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCommonRushCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNggButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNggButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNggButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCommonRushCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNggStone(on root: SCNNode) {
        if root.childNode(withName: "htNggStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNggStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCommonRushCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNggSoil(on root: SCNNode) {
        if root.childNode(withName: "htNggSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNggSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCommonRushCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNggCloth(on root: SCNNode) {
        if root.childNode(withName: "htNggCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNggCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCommonRushCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNggBase(on root: SCNNode) {
        if root.childNode(withName: "htNggBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNggBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCommonRushCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNggShadow(on root: SCNNode) {
        if root.childNode(withName: "htNggShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNggShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCommonRushCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCommonRushCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
