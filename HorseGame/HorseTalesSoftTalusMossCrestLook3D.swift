import SceneKit
import UIKit

/// Soft HT SoftTalusMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTalusMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSkwBlooms(on: root)
        addSkwStems(on: root)
        addSkwLeaves(on: root)
        addSkwBees(on: root)
        addSkwDew(on: root)
        addSkwGrass(on: root)
        addSkwButterfly(on: root)
        addSkwStone(on: root)
        addSkwSoil(on: root)
        addSkwCloth(on: root)
        addSkwBase(on: root)
        addSkwShadow(on: root)
        polishSoftTalusMossCrestMaterials(on: root)
    }

    private static func addSkwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSkwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTalusMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkwStems(on root: SCNNode) {
        if root.childNode(withName: "htSkwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTalusMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSkwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSkwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTalusMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSkwBees(on root: SCNNode) {
        if root.childNode(withName: "htSkwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTalusMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkwDew(on root: SCNNode) {
        if root.childNode(withName: "htSkwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTalusMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSkwGrass(on root: SCNNode) {
        if root.childNode(withName: "htSkwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTalusMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSkwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSkwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTalusMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSkwStone(on root: SCNNode) {
        if root.childNode(withName: "htSkwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTalusMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSkwSoil(on root: SCNNode) {
        if root.childNode(withName: "htSkwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTalusMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkwCloth(on root: SCNNode) {
        if root.childNode(withName: "htSkwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTalusMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkwBase(on root: SCNNode) {
        if root.childNode(withName: "htSkwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTalusMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSkwShadow(on root: SCNNode) {
        if root.childNode(withName: "htSkwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSkwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTalusMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTalusMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
