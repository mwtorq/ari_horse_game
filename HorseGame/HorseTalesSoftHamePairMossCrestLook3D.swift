import SceneKit
import UIKit

/// Soft HT SoftHamePairMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHamePairMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBXPBlooms(on: root)
        addBXPStems(on: root)
        addBXPLeaves(on: root)
        addBXPBees(on: root)
        addBXPDew(on: root)
        addBXPGrass(on: root)
        addBXPButterfly(on: root)
        addBXPStone(on: root)
        addBXPSoil(on: root)
        addBXPCloth(on: root)
        addBXPBase(on: root)
        addBXPShadow(on: root)
        polishSoftHamePairMossCrestMaterials(on: root)
    }

    private static func addBXPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBXPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXPBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHamePairMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXPStems(on root: SCNNode) {
        if root.childNode(withName: "htBXPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXPStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHamePairMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBXPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXPLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHamePairMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBXPBees(on root: SCNNode) {
        if root.childNode(withName: "htBXPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXPBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHamePairMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXPDew(on root: SCNNode) {
        if root.childNode(withName: "htBXPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXPDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHamePairMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBXPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBXPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXPGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHamePairMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBXPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBXPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXPButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHamePairMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBXPStone(on root: SCNNode) {
        if root.childNode(withName: "htBXPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXPStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHamePairMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBXPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBXPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXPSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHamePairMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBXPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXPCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHamePairMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXPBase(on root: SCNNode) {
        if root.childNode(withName: "htBXPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXPBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHamePairMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBXPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBXPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBXPShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHamePairMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHamePairMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
