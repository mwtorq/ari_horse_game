import SceneKit
import UIKit

/// Soft HT SoftCorralMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCorralMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLbwBlooms(on: root)
        addLbwStems(on: root)
        addLbwLeaves(on: root)
        addLbwBees(on: root)
        addLbwDew(on: root)
        addLbwGrass(on: root)
        addLbwButterfly(on: root)
        addLbwStone(on: root)
        addLbwSoil(on: root)
        addLbwCloth(on: root)
        addLbwBase(on: root)
        addLbwShadow(on: root)
        polishSoftCorralMossCrestMaterials(on: root)
    }

    private static func addLbwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLbwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCorralMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbwStems(on root: SCNNode) {
        if root.childNode(withName: "htLbwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCorralMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLbwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLbwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCorralMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLbwBees(on root: SCNNode) {
        if root.childNode(withName: "htLbwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCorralMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbwDew(on root: SCNNode) {
        if root.childNode(withName: "htLbwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCorralMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLbwGrass(on root: SCNNode) {
        if root.childNode(withName: "htLbwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCorralMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLbwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLbwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCorralMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbwStone(on root: SCNNode) {
        if root.childNode(withName: "htLbwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCorralMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLbwSoil(on root: SCNNode) {
        if root.childNode(withName: "htLbwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCorralMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbwCloth(on root: SCNNode) {
        if root.childNode(withName: "htLbwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCorralMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbwBase(on root: SCNNode) {
        if root.childNode(withName: "htLbwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCorralMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbwShadow(on root: SCNNode) {
        if root.childNode(withName: "htLbwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCorralMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCorralMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
