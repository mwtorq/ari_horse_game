import SceneKit
import UIKit

/// Soft HT SoftForgeBellowsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftForgeBellowsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLjbBlooms(on: root)
        addLjbStems(on: root)
        addLjbLeaves(on: root)
        addLjbBees(on: root)
        addLjbDew(on: root)
        addLjbGrass(on: root)
        addLjbButterfly(on: root)
        addLjbStone(on: root)
        addLjbSoil(on: root)
        addLjbCloth(on: root)
        addLjbBase(on: root)
        addLjbShadow(on: root)
        polishSoftForgeBellowsMossCrestMaterials(on: root)
    }

    private static func addLjbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLjbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjbBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softForgeBellowsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLjbStems(on root: SCNNode) {
        if root.childNode(withName: "htLjbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjbStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softForgeBellowsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLjbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLjbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjbLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softForgeBellowsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLjbBees(on root: SCNNode) {
        if root.childNode(withName: "htLjbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjbBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softForgeBellowsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLjbDew(on root: SCNNode) {
        if root.childNode(withName: "htLjbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjbDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softForgeBellowsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLjbGrass(on root: SCNNode) {
        if root.childNode(withName: "htLjbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjbGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softForgeBellowsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLjbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLjbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjbButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softForgeBellowsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLjbStone(on root: SCNNode) {
        if root.childNode(withName: "htLjbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjbStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softForgeBellowsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLjbSoil(on root: SCNNode) {
        if root.childNode(withName: "htLjbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjbSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softForgeBellowsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLjbCloth(on root: SCNNode) {
        if root.childNode(withName: "htLjbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjbCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softForgeBellowsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLjbBase(on root: SCNNode) {
        if root.childNode(withName: "htLjbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjbBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softForgeBellowsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLjbShadow(on root: SCNNode) {
        if root.childNode(withName: "htLjbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjbShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softForgeBellowsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftForgeBellowsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
