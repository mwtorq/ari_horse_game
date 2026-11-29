import SceneKit
import UIKit

/// Soft HT SoftDuneGrassMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDuneGrassMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLleBlooms(on: root)
        addLleStems(on: root)
        addLleLeaves(on: root)
        addLleBees(on: root)
        addLleDew(on: root)
        addLleGrass(on: root)
        addLleButterfly(on: root)
        addLleStone(on: root)
        addLleSoil(on: root)
        addLleCloth(on: root)
        addLleBase(on: root)
        addLleShadow(on: root)
        polishSoftDuneGrassMossCrestMaterials(on: root)
    }

    private static func addLleBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLleBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLleBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDuneGrassMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLleStems(on root: SCNNode) {
        if root.childNode(withName: "htLleStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLleStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDuneGrassMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLleLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLleLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLleLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDuneGrassMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLleBees(on root: SCNNode) {
        if root.childNode(withName: "htLleBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLleBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDuneGrassMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLleDew(on root: SCNNode) {
        if root.childNode(withName: "htLleDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLleDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDuneGrassMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLleGrass(on root: SCNNode) {
        if root.childNode(withName: "htLleGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLleGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDuneGrassMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLleButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLleButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLleButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDuneGrassMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLleStone(on root: SCNNode) {
        if root.childNode(withName: "htLleStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLleStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDuneGrassMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLleSoil(on root: SCNNode) {
        if root.childNode(withName: "htLleSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLleSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDuneGrassMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLleCloth(on root: SCNNode) {
        if root.childNode(withName: "htLleCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLleCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDuneGrassMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLleBase(on root: SCNNode) {
        if root.childNode(withName: "htLleBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLleBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDuneGrassMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLleShadow(on root: SCNNode) {
        if root.childNode(withName: "htLleShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLleShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDuneGrassMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDuneGrassMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
