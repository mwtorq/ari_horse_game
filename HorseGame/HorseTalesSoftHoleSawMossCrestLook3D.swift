import SceneKit
import UIKit

/// Soft HT SoftHoleSawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoleSawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDPBlooms(on: root)
        addDDPStems(on: root)
        addDDPLeaves(on: root)
        addDDPBees(on: root)
        addDDPDew(on: root)
        addDDPGrass(on: root)
        addDDPButterfly(on: root)
        addDDPStone(on: root)
        addDDPSoil(on: root)
        addDDPCloth(on: root)
        addDDPBase(on: root)
        addDDPShadow(on: root)
        polishSoftHoleSawMossCrestMaterials(on: root)
    }

    private static func addDDPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDPBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoleSawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDPStems(on root: SCNNode) {
        if root.childNode(withName: "htDDPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDPStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoleSawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDPLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoleSawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDPBees(on root: SCNNode) {
        if root.childNode(withName: "htDDPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDPBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoleSawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDPDew(on root: SCNNode) {
        if root.childNode(withName: "htDDPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDPDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoleSawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDPGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoleSawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDPButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoleSawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDPStone(on root: SCNNode) {
        if root.childNode(withName: "htDDPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDPStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoleSawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDDPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDPSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoleSawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDDPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDPCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoleSawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDPBase(on root: SCNNode) {
        if root.childNode(withName: "htDDPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDPBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoleSawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDPShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoleSawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoleSawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
