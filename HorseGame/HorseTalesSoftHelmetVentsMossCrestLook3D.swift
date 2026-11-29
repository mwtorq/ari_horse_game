import SceneKit
import UIKit

/// Soft HT SoftHelmetVentsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetVentsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICPBlooms(on: root)
        addICPStems(on: root)
        addICPLeaves(on: root)
        addICPBees(on: root)
        addICPDew(on: root)
        addICPGrass(on: root)
        addICPButterfly(on: root)
        addICPStone(on: root)
        addICPSoil(on: root)
        addICPCloth(on: root)
        addICPBase(on: root)
        addICPShadow(on: root)
        polishSoftHelmetVentsMossCrestMaterials(on: root)
    }

    private static func addICPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetVentsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICPStems(on root: SCNNode) {
        if root.childNode(withName: "htICPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetVentsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htICPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetVentsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICPBees(on root: SCNNode) {
        if root.childNode(withName: "htICPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetVentsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICPDew(on root: SCNNode) {
        if root.childNode(withName: "htICPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetVentsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICPGrass(on root: SCNNode) {
        if root.childNode(withName: "htICPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetVentsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetVentsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICPStone(on root: SCNNode) {
        if root.childNode(withName: "htICPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetVentsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICPSoil(on root: SCNNode) {
        if root.childNode(withName: "htICPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHelmetVentsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICPCloth(on root: SCNNode) {
        if root.childNode(withName: "htICPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHelmetVentsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICPBase(on root: SCNNode) {
        if root.childNode(withName: "htICPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHelmetVentsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICPShadow(on root: SCNNode) {
        if root.childNode(withName: "htICPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHelmetVentsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetVentsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
