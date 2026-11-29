import SceneKit
import UIKit

/// Soft HT SoftPartsBinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPartsBinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYPBlooms(on: root)
        addCYPStems(on: root)
        addCYPLeaves(on: root)
        addCYPBees(on: root)
        addCYPDew(on: root)
        addCYPGrass(on: root)
        addCYPButterfly(on: root)
        addCYPStone(on: root)
        addCYPSoil(on: root)
        addCYPCloth(on: root)
        addCYPBase(on: root)
        addCYPShadow(on: root)
        polishSoftPartsBinMossCrestMaterials(on: root)
    }

    private static func addCYPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYPBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPartsBinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYPStems(on root: SCNNode) {
        if root.childNode(withName: "htCYPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYPStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPartsBinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYPLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPartsBinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYPBees(on root: SCNNode) {
        if root.childNode(withName: "htCYPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYPBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPartsBinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYPDew(on root: SCNNode) {
        if root.childNode(withName: "htCYPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYPDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPartsBinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYPGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPartsBinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYPButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPartsBinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYPStone(on root: SCNNode) {
        if root.childNode(withName: "htCYPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYPStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPartsBinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCYPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYPSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPartsBinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCYPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYPCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPartsBinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYPBase(on root: SCNNode) {
        if root.childNode(withName: "htCYPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYPBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPartsBinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYPShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPartsBinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPartsBinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
