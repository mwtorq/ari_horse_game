import SceneKit
import UIKit

/// Soft HT SoftTourmalineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTourmalineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLmwBlooms(on: root)
        addLmwStems(on: root)
        addLmwLeaves(on: root)
        addLmwBees(on: root)
        addLmwDew(on: root)
        addLmwGrass(on: root)
        addLmwButterfly(on: root)
        addLmwStone(on: root)
        addLmwSoil(on: root)
        addLmwCloth(on: root)
        addLmwBase(on: root)
        addLmwShadow(on: root)
        polishSoftTourmalineMossCrestMaterials(on: root)
    }

    private static func addLmwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLmwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmwBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTourmalineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmwStems(on root: SCNNode) {
        if root.childNode(withName: "htLmwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmwStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTourmalineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLmwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLmwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmwLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTourmalineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLmwBees(on root: SCNNode) {
        if root.childNode(withName: "htLmwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmwBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTourmalineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmwDew(on root: SCNNode) {
        if root.childNode(withName: "htLmwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmwDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTourmalineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLmwGrass(on root: SCNNode) {
        if root.childNode(withName: "htLmwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmwGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTourmalineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLmwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLmwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmwButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTourmalineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLmwStone(on root: SCNNode) {
        if root.childNode(withName: "htLmwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmwStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTourmalineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLmwSoil(on root: SCNNode) {
        if root.childNode(withName: "htLmwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmwSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTourmalineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmwCloth(on root: SCNNode) {
        if root.childNode(withName: "htLmwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmwCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTourmalineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmwBase(on root: SCNNode) {
        if root.childNode(withName: "htLmwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmwBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTourmalineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLmwShadow(on root: SCNNode) {
        if root.childNode(withName: "htLmwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLmwShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTourmalineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTourmalineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
