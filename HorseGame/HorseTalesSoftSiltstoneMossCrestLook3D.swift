import SceneKit
import UIKit

/// Soft HT SoftSiltstoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSiltstoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLguBlooms(on: root)
        addLguStems(on: root)
        addLguLeaves(on: root)
        addLguBees(on: root)
        addLguDew(on: root)
        addLguGrass(on: root)
        addLguButterfly(on: root)
        addLguStone(on: root)
        addLguSoil(on: root)
        addLguCloth(on: root)
        addLguBase(on: root)
        addLguShadow(on: root)
        polishSoftSiltstoneMossCrestMaterials(on: root)
    }

    private static func addLguBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLguBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLguBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSiltstoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLguStems(on root: SCNNode) {
        if root.childNode(withName: "htLguStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLguStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSiltstoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLguLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLguLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLguLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSiltstoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLguBees(on root: SCNNode) {
        if root.childNode(withName: "htLguBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLguBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSiltstoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLguDew(on root: SCNNode) {
        if root.childNode(withName: "htLguDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLguDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSiltstoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLguGrass(on root: SCNNode) {
        if root.childNode(withName: "htLguGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLguGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSiltstoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLguButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLguButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLguButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSiltstoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLguStone(on root: SCNNode) {
        if root.childNode(withName: "htLguStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLguStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSiltstoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLguSoil(on root: SCNNode) {
        if root.childNode(withName: "htLguSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLguSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSiltstoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLguCloth(on root: SCNNode) {
        if root.childNode(withName: "htLguCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLguCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSiltstoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLguBase(on root: SCNNode) {
        if root.childNode(withName: "htLguBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLguBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSiltstoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLguShadow(on root: SCNNode) {
        if root.childNode(withName: "htLguShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLguShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSiltstoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSiltstoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
