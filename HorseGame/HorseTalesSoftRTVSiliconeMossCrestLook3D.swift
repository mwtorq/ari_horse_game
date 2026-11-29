import SceneKit
import UIKit

/// Soft HT SoftRTVSiliconeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRTVSiliconeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDPBlooms(on: root)
        addEDPStems(on: root)
        addEDPLeaves(on: root)
        addEDPBees(on: root)
        addEDPDew(on: root)
        addEDPGrass(on: root)
        addEDPButterfly(on: root)
        addEDPStone(on: root)
        addEDPSoil(on: root)
        addEDPCloth(on: root)
        addEDPBase(on: root)
        addEDPShadow(on: root)
        polishSoftRTVSiliconeMossCrestMaterials(on: root)
    }

    private static func addEDPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softRTVSiliconeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDPStems(on root: SCNNode) {
        if root.childNode(withName: "htEDPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softRTVSiliconeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softRTVSiliconeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDPBees(on root: SCNNode) {
        if root.childNode(withName: "htEDPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softRTVSiliconeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDPDew(on root: SCNNode) {
        if root.childNode(withName: "htEDPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softRTVSiliconeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDPGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softRTVSiliconeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softRTVSiliconeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDPStone(on root: SCNNode) {
        if root.childNode(withName: "htEDPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softRTVSiliconeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDPSoil(on root: SCNNode) {
        if root.childNode(withName: "htEDPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRTVSiliconeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDPCloth(on root: SCNNode) {
        if root.childNode(withName: "htEDPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRTVSiliconeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDPBase(on root: SCNNode) {
        if root.childNode(withName: "htEDPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRTVSiliconeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDPShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softRTVSiliconeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRTVSiliconeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
