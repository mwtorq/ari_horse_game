import SceneKit
import UIKit

/// Soft HT SoftLathyrus accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLathyrusLook3D {

    static func applyAll(on root: SCNNode) {
        addLthBlooms(on: root)
        addLthStems(on: root)
        addLthLeaves(on: root)
        addLthBees(on: root)
        addLthDew(on: root)
        addLthGrass(on: root)
        addLthButterfly(on: root)
        addLthStone(on: root)
        addLthSoil(on: root)
        addLthCloth(on: root)
        addLthBase(on: root)
        addLthShadow(on: root)
        polishSoftLathyrusMaterials(on: root)
    }

    private static func addLthBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLthBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLthBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLathyrusBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLthStems(on root: SCNNode) {
        if root.childNode(withName: "htLthStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLthStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLathyrusStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLthLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLthLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLthLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLathyrusLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLthBees(on root: SCNNode) {
        if root.childNode(withName: "htLthBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLthBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLathyrusBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLthDew(on root: SCNNode) {
        if root.childNode(withName: "htLthDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLthDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLathyrusDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLthGrass(on root: SCNNode) {
        if root.childNode(withName: "htLthGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLthGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLathyrusGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLthButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLthButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLthButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLathyrusButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLthStone(on root: SCNNode) {
        if root.childNode(withName: "htLthStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLthStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLathyrusStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLthSoil(on root: SCNNode) {
        if root.childNode(withName: "htLthSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLthSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLathyrusSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLthCloth(on root: SCNNode) {
        if root.childNode(withName: "htLthCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLthCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLathyrusCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLthBase(on root: SCNNode) {
        if root.childNode(withName: "htLthBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLthBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLathyrusBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLthShadow(on root: SCNNode) {
        if root.childNode(withName: "htLthShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLthShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLathyrusShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLathyrusMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
