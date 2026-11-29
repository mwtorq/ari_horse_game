import SceneKit
import UIKit

/// Soft HT SoftTileSpacerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTileSpacerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDGPBlooms(on: root)
        addDGPStems(on: root)
        addDGPLeaves(on: root)
        addDGPBees(on: root)
        addDGPDew(on: root)
        addDGPGrass(on: root)
        addDGPButterfly(on: root)
        addDGPStone(on: root)
        addDGPSoil(on: root)
        addDGPCloth(on: root)
        addDGPBase(on: root)
        addDGPShadow(on: root)
        polishSoftTileSpacerMossCrestMaterials(on: root)
    }

    private static func addDGPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDGPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGPBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTileSpacerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGPStems(on root: SCNNode) {
        if root.childNode(withName: "htDGPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGPStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTileSpacerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDGPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGPLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTileSpacerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDGPBees(on root: SCNNode) {
        if root.childNode(withName: "htDGPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGPBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTileSpacerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGPDew(on root: SCNNode) {
        if root.childNode(withName: "htDGPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGPDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTileSpacerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDGPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDGPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGPGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTileSpacerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDGPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDGPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGPButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTileSpacerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDGPStone(on root: SCNNode) {
        if root.childNode(withName: "htDGPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGPStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTileSpacerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDGPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDGPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGPSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTileSpacerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDGPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGPCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTileSpacerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGPBase(on root: SCNNode) {
        if root.childNode(withName: "htDGPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGPBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTileSpacerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDGPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDGPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDGPShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTileSpacerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTileSpacerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
