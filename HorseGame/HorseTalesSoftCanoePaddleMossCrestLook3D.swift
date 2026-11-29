import SceneKit
import UIKit

/// Soft HT SoftCanoePaddleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCanoePaddleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAmwBlooms(on: root)
        addAmwStems(on: root)
        addAmwLeaves(on: root)
        addAmwBees(on: root)
        addAmwDew(on: root)
        addAmwGrass(on: root)
        addAmwButterfly(on: root)
        addAmwStone(on: root)
        addAmwSoil(on: root)
        addAmwCloth(on: root)
        addAmwBase(on: root)
        addAmwShadow(on: root)
        polishSoftCanoePaddleMossCrestMaterials(on: root)
    }

    private static func addAmwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAmwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmwBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCanoePaddleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAmwStems(on root: SCNNode) {
        if root.childNode(withName: "htAmwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmwStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCanoePaddleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAmwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAmwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmwLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCanoePaddleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAmwBees(on root: SCNNode) {
        if root.childNode(withName: "htAmwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmwBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCanoePaddleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAmwDew(on root: SCNNode) {
        if root.childNode(withName: "htAmwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmwDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCanoePaddleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAmwGrass(on root: SCNNode) {
        if root.childNode(withName: "htAmwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmwGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCanoePaddleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAmwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAmwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmwButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCanoePaddleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAmwStone(on root: SCNNode) {
        if root.childNode(withName: "htAmwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmwStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCanoePaddleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAmwSoil(on root: SCNNode) {
        if root.childNode(withName: "htAmwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmwSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCanoePaddleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAmwCloth(on root: SCNNode) {
        if root.childNode(withName: "htAmwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmwCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCanoePaddleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAmwBase(on root: SCNNode) {
        if root.childNode(withName: "htAmwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmwBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCanoePaddleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAmwShadow(on root: SCNNode) {
        if root.childNode(withName: "htAmwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAmwShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCanoePaddleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCanoePaddleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
