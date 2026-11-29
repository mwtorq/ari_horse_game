import SceneKit
import UIKit

/// Soft HT SoftEffigurateCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEffigurateCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDexBlooms(on: root)
        addDexStems(on: root)
        addDexLeaves(on: root)
        addDexBees(on: root)
        addDexDew(on: root)
        addDexGrass(on: root)
        addDexButterfly(on: root)
        addDexStone(on: root)
        addDexSoil(on: root)
        addDexCloth(on: root)
        addDexBase(on: root)
        addDexShadow(on: root)
        polishSoftEffigurateCrestMaterials(on: root)
    }

    private static func addDexBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDexBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDexBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softEffigurateCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDexStems(on root: SCNNode) {
        if root.childNode(withName: "htDexStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDexStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softEffigurateCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDexLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDexLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDexLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softEffigurateCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDexBees(on root: SCNNode) {
        if root.childNode(withName: "htDexBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDexBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softEffigurateCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDexDew(on root: SCNNode) {
        if root.childNode(withName: "htDexDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDexDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softEffigurateCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDexGrass(on root: SCNNode) {
        if root.childNode(withName: "htDexGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDexGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softEffigurateCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDexButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDexButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDexButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softEffigurateCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDexStone(on root: SCNNode) {
        if root.childNode(withName: "htDexStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDexStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softEffigurateCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDexSoil(on root: SCNNode) {
        if root.childNode(withName: "htDexSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDexSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEffigurateCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDexCloth(on root: SCNNode) {
        if root.childNode(withName: "htDexCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDexCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEffigurateCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDexBase(on root: SCNNode) {
        if root.childNode(withName: "htDexBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDexBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEffigurateCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDexShadow(on root: SCNNode) {
        if root.childNode(withName: "htDexShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDexShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEffigurateCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEffigurateCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
