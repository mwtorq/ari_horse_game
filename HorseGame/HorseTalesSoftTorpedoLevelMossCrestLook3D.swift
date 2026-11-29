import SceneKit
import UIKit

/// Soft HT SoftTorpedoLevelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTorpedoLevelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCZPBlooms(on: root)
        addCZPStems(on: root)
        addCZPLeaves(on: root)
        addCZPBees(on: root)
        addCZPDew(on: root)
        addCZPGrass(on: root)
        addCZPButterfly(on: root)
        addCZPStone(on: root)
        addCZPSoil(on: root)
        addCZPCloth(on: root)
        addCZPBase(on: root)
        addCZPShadow(on: root)
        polishSoftTorpedoLevelMossCrestMaterials(on: root)
    }

    private static func addCZPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCZPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZPBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTorpedoLevelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZPStems(on root: SCNNode) {
        if root.childNode(withName: "htCZPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZPStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTorpedoLevelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCZPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZPLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTorpedoLevelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCZPBees(on root: SCNNode) {
        if root.childNode(withName: "htCZPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZPBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTorpedoLevelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZPDew(on root: SCNNode) {
        if root.childNode(withName: "htCZPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZPDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTorpedoLevelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCZPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCZPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZPGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTorpedoLevelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCZPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCZPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZPButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTorpedoLevelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZPStone(on root: SCNNode) {
        if root.childNode(withName: "htCZPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZPStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTorpedoLevelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCZPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZPSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTorpedoLevelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCZPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZPCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTorpedoLevelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZPBase(on root: SCNNode) {
        if root.childNode(withName: "htCZPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZPBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTorpedoLevelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCZPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZPShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTorpedoLevelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTorpedoLevelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
