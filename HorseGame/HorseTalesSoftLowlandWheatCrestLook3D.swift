import SceneKit
import UIKit

/// Soft HT SoftLowlandWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLowlandWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLwwBlooms(on: root)
        addLwwStems(on: root)
        addLwwLeaves(on: root)
        addLwwBees(on: root)
        addLwwDew(on: root)
        addLwwGrass(on: root)
        addLwwButterfly(on: root)
        addLwwStone(on: root)
        addLwwSoil(on: root)
        addLwwCloth(on: root)
        addLwwBase(on: root)
        addLwwShadow(on: root)
        polishSoftLowlandWheatCrestMaterials(on: root)
    }

    private static func addLwwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLwwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLowlandWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLwwStems(on root: SCNNode) {
        if root.childNode(withName: "htLwwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLowlandWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLwwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLwwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLowlandWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLwwBees(on root: SCNNode) {
        if root.childNode(withName: "htLwwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLowlandWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLwwDew(on root: SCNNode) {
        if root.childNode(withName: "htLwwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLowlandWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLwwGrass(on root: SCNNode) {
        if root.childNode(withName: "htLwwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLowlandWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLwwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLwwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLowlandWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLwwStone(on root: SCNNode) {
        if root.childNode(withName: "htLwwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLowlandWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLwwSoil(on root: SCNNode) {
        if root.childNode(withName: "htLwwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLowlandWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLwwCloth(on root: SCNNode) {
        if root.childNode(withName: "htLwwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLowlandWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLwwBase(on root: SCNNode) {
        if root.childNode(withName: "htLwwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLowlandWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLwwShadow(on root: SCNNode) {
        if root.childNode(withName: "htLwwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLwwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLowlandWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLowlandWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
