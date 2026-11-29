import SceneKit
import UIKit

/// Soft HT SoftNeedleLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCPBlooms(on: root)
        addKCPStems(on: root)
        addKCPLeaves(on: root)
        addKCPBees(on: root)
        addKCPDew(on: root)
        addKCPGrass(on: root)
        addKCPButterfly(on: root)
        addKCPStone(on: root)
        addKCPSoil(on: root)
        addKCPCloth(on: root)
        addKCPBase(on: root)
        addKCPShadow(on: root)
        polishSoftNeedleLabelMossCrestMaterials(on: root)
    }

    private static func addKCPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCPStems(on root: SCNNode) {
        if root.childNode(withName: "htKCPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCPBees(on root: SCNNode) {
        if root.childNode(withName: "htKCPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCPDew(on root: SCNNode) {
        if root.childNode(withName: "htKCPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCPGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCPStone(on root: SCNNode) {
        if root.childNode(withName: "htKCPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCPSoil(on root: SCNNode) {
        if root.childNode(withName: "htKCPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCPCloth(on root: SCNNode) {
        if root.childNode(withName: "htKCPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCPBase(on root: SCNNode) {
        if root.childNode(withName: "htKCPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCPShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
