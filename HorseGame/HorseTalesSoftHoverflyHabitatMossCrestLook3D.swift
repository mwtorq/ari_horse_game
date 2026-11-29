import SceneKit
import UIKit

/// Soft HT SoftHoverflyHabitatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoverflyHabitatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDRPBlooms(on: root)
        addDRPStems(on: root)
        addDRPLeaves(on: root)
        addDRPBees(on: root)
        addDRPDew(on: root)
        addDRPGrass(on: root)
        addDRPButterfly(on: root)
        addDRPStone(on: root)
        addDRPSoil(on: root)
        addDRPCloth(on: root)
        addDRPBase(on: root)
        addDRPShadow(on: root)
        polishSoftHoverflyHabitatMossCrestMaterials(on: root)
    }

    private static func addDRPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDRPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoverflyHabitatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRPStems(on root: SCNNode) {
        if root.childNode(withName: "htDRPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoverflyHabitatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoverflyHabitatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDRPBees(on root: SCNNode) {
        if root.childNode(withName: "htDRPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoverflyHabitatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRPDew(on root: SCNNode) {
        if root.childNode(withName: "htDRPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoverflyHabitatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDRPGrass(on root: SCNNode) {
        if root.childNode(withName: "htDRPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoverflyHabitatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDRPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDRPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoverflyHabitatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRPStone(on root: SCNNode) {
        if root.childNode(withName: "htDRPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoverflyHabitatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRPSoil(on root: SCNNode) {
        if root.childNode(withName: "htDRPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoverflyHabitatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRPCloth(on root: SCNNode) {
        if root.childNode(withName: "htDRPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoverflyHabitatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRPBase(on root: SCNNode) {
        if root.childNode(withName: "htDRPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoverflyHabitatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRPShadow(on root: SCNNode) {
        if root.childNode(withName: "htDRPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoverflyHabitatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoverflyHabitatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
