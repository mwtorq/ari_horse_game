import SceneKit
import UIKit

/// Soft HT SoftDrillingHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDrillingHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDATBlooms(on: root)
        addDATStems(on: root)
        addDATLeaves(on: root)
        addDATBees(on: root)
        addDATDew(on: root)
        addDATGrass(on: root)
        addDATButterfly(on: root)
        addDATStone(on: root)
        addDATSoil(on: root)
        addDATCloth(on: root)
        addDATBase(on: root)
        addDATShadow(on: root)
        polishSoftDrillingHammerMossCrestMaterials(on: root)
    }

    private static func addDATBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDATBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDATBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDrillingHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDATStems(on root: SCNNode) {
        if root.childNode(withName: "htDATStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDATStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDrillingHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDATLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDATLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDATLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDrillingHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDATBees(on root: SCNNode) {
        if root.childNode(withName: "htDATBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDATBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDrillingHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDATDew(on root: SCNNode) {
        if root.childNode(withName: "htDATDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDATDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDrillingHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDATGrass(on root: SCNNode) {
        if root.childNode(withName: "htDATGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDATGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDrillingHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDATButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDATButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDATButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDrillingHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDATStone(on root: SCNNode) {
        if root.childNode(withName: "htDATStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDATStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDrillingHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDATSoil(on root: SCNNode) {
        if root.childNode(withName: "htDATSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDATSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDrillingHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDATCloth(on root: SCNNode) {
        if root.childNode(withName: "htDATCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDATCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDrillingHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDATBase(on root: SCNNode) {
        if root.childNode(withName: "htDATBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDATBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDrillingHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDATShadow(on root: SCNNode) {
        if root.childNode(withName: "htDATShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDATShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDrillingHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDrillingHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
