import SceneKit
import UIKit

/// Soft HT SoftSandstoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSandstoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIguBlooms(on: root)
        addIguStems(on: root)
        addIguLeaves(on: root)
        addIguBees(on: root)
        addIguDew(on: root)
        addIguGrass(on: root)
        addIguButterfly(on: root)
        addIguStone(on: root)
        addIguSoil(on: root)
        addIguCloth(on: root)
        addIguBase(on: root)
        addIguShadow(on: root)
        polishSoftSandstoneMossCrestMaterials(on: root)
    }

    private static func addIguBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIguBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIguBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSandstoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIguStems(on root: SCNNode) {
        if root.childNode(withName: "htIguStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIguStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSandstoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIguLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIguLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIguLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSandstoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIguBees(on root: SCNNode) {
        if root.childNode(withName: "htIguBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIguBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSandstoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIguDew(on root: SCNNode) {
        if root.childNode(withName: "htIguDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIguDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSandstoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIguGrass(on root: SCNNode) {
        if root.childNode(withName: "htIguGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIguGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSandstoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIguButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIguButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIguButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSandstoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIguStone(on root: SCNNode) {
        if root.childNode(withName: "htIguStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIguStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSandstoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIguSoil(on root: SCNNode) {
        if root.childNode(withName: "htIguSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIguSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSandstoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIguCloth(on root: SCNNode) {
        if root.childNode(withName: "htIguCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIguCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSandstoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIguBase(on root: SCNNode) {
        if root.childNode(withName: "htIguBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIguBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSandstoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIguShadow(on root: SCNNode) {
        if root.childNode(withName: "htIguShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIguShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSandstoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSandstoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
