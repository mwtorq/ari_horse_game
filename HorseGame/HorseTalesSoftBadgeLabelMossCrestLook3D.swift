import SceneKit
import UIKit

/// Soft HT SoftBadgeLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMPBlooms(on: root)
        addJMPStems(on: root)
        addJMPLeaves(on: root)
        addJMPBees(on: root)
        addJMPDew(on: root)
        addJMPGrass(on: root)
        addJMPButterfly(on: root)
        addJMPStone(on: root)
        addJMPSoil(on: root)
        addJMPCloth(on: root)
        addJMPBase(on: root)
        addJMPShadow(on: root)
        polishSoftBadgeLabelMossCrestMaterials(on: root)
    }

    private static func addJMPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMPStems(on root: SCNNode) {
        if root.childNode(withName: "htJMPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMPBees(on root: SCNNode) {
        if root.childNode(withName: "htJMPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMPDew(on root: SCNNode) {
        if root.childNode(withName: "htJMPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMPGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMPStone(on root: SCNNode) {
        if root.childNode(withName: "htJMPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMPSoil(on root: SCNNode) {
        if root.childNode(withName: "htJMPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBadgeLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMPCloth(on root: SCNNode) {
        if root.childNode(withName: "htJMPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBadgeLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMPBase(on root: SCNNode) {
        if root.childNode(withName: "htJMPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBadgeLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMPShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBadgeLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
