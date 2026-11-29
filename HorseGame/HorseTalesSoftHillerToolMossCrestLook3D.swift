import SceneKit
import UIKit

/// Soft HT SoftHillerToolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHillerToolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMPBlooms(on: root)
        addDMPStems(on: root)
        addDMPLeaves(on: root)
        addDMPBees(on: root)
        addDMPDew(on: root)
        addDMPGrass(on: root)
        addDMPButterfly(on: root)
        addDMPStone(on: root)
        addDMPSoil(on: root)
        addDMPCloth(on: root)
        addDMPBase(on: root)
        addDMPShadow(on: root)
        polishSoftHillerToolMossCrestMaterials(on: root)
    }

    private static func addDMPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHillerToolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMPStems(on root: SCNNode) {
        if root.childNode(withName: "htDMPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHillerToolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHillerToolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMPBees(on root: SCNNode) {
        if root.childNode(withName: "htDMPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHillerToolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMPDew(on root: SCNNode) {
        if root.childNode(withName: "htDMPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHillerToolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHillerToolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHillerToolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMPStone(on root: SCNNode) {
        if root.childNode(withName: "htDMPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHillerToolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDMPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHillerToolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDMPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHillerToolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMPBase(on root: SCNNode) {
        if root.childNode(withName: "htDMPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHillerToolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHillerToolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHillerToolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
