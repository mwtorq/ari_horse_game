import SceneKit
import UIKit

/// Soft HT SoftHikingPoleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHikingPoleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLigBlooms(on: root)
        addLigStems(on: root)
        addLigLeaves(on: root)
        addLigBees(on: root)
        addLigDew(on: root)
        addLigGrass(on: root)
        addLigButterfly(on: root)
        addLigStone(on: root)
        addLigSoil(on: root)
        addLigCloth(on: root)
        addLigBase(on: root)
        addLigShadow(on: root)
        polishSoftHikingPoleMossCrestMaterials(on: root)
    }

    private static func addLigBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLigBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLigBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHikingPoleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLigStems(on root: SCNNode) {
        if root.childNode(withName: "htLigStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLigStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHikingPoleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLigLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLigLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLigLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHikingPoleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLigBees(on root: SCNNode) {
        if root.childNode(withName: "htLigBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLigBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHikingPoleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLigDew(on root: SCNNode) {
        if root.childNode(withName: "htLigDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLigDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHikingPoleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLigGrass(on root: SCNNode) {
        if root.childNode(withName: "htLigGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLigGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHikingPoleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLigButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLigButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLigButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHikingPoleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLigStone(on root: SCNNode) {
        if root.childNode(withName: "htLigStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLigStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHikingPoleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLigSoil(on root: SCNNode) {
        if root.childNode(withName: "htLigSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLigSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHikingPoleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLigCloth(on root: SCNNode) {
        if root.childNode(withName: "htLigCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLigCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHikingPoleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLigBase(on root: SCNNode) {
        if root.childNode(withName: "htLigBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLigBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHikingPoleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLigShadow(on root: SCNNode) {
        if root.childNode(withName: "htLigShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLigShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHikingPoleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHikingPoleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
