import SceneKit
import UIKit

/// Soft HT SoftHemostatBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHemostatBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDPBlooms(on: root)
        addGDPStems(on: root)
        addGDPLeaves(on: root)
        addGDPBees(on: root)
        addGDPDew(on: root)
        addGDPGrass(on: root)
        addGDPButterfly(on: root)
        addGDPStone(on: root)
        addGDPSoil(on: root)
        addGDPCloth(on: root)
        addGDPBase(on: root)
        addGDPShadow(on: root)
        polishSoftHemostatBarnMossCrestMaterials(on: root)
    }

    private static func addGDPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHemostatBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDPStems(on root: SCNNode) {
        if root.childNode(withName: "htGDPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHemostatBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHemostatBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDPBees(on root: SCNNode) {
        if root.childNode(withName: "htGDPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHemostatBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDPDew(on root: SCNNode) {
        if root.childNode(withName: "htGDPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHemostatBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHemostatBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHemostatBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDPStone(on root: SCNNode) {
        if root.childNode(withName: "htGDPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHemostatBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGDPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHemostatBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGDPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHemostatBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDPBase(on root: SCNNode) {
        if root.childNode(withName: "htGDPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHemostatBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHemostatBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHemostatBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
