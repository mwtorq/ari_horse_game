import SceneKit
import UIKit

/// Soft HT SoftSandstonePrairieCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSandstonePrairieCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSdsBlooms(on: root)
        addSdsStems(on: root)
        addSdsLeaves(on: root)
        addSdsBees(on: root)
        addSdsDew(on: root)
        addSdsGrass(on: root)
        addSdsButterfly(on: root)
        addSdsStone(on: root)
        addSdsSoil(on: root)
        addSdsCloth(on: root)
        addSdsBase(on: root)
        addSdsShadow(on: root)
        polishSoftSandstonePrairieCrestMaterials(on: root)
    }

    private static func addSdsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSdsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdsBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSandstonePrairieCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdsStems(on root: SCNNode) {
        if root.childNode(withName: "htSdsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdsStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSandstonePrairieCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSdsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSdsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdsLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSandstonePrairieCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSdsBees(on root: SCNNode) {
        if root.childNode(withName: "htSdsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdsBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSandstonePrairieCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdsDew(on root: SCNNode) {
        if root.childNode(withName: "htSdsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdsDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSandstonePrairieCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSdsGrass(on root: SCNNode) {
        if root.childNode(withName: "htSdsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdsGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSandstonePrairieCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSdsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSdsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdsButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSandstonePrairieCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdsStone(on root: SCNNode) {
        if root.childNode(withName: "htSdsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdsStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSandstonePrairieCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSdsSoil(on root: SCNNode) {
        if root.childNode(withName: "htSdsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdsSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSandstonePrairieCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdsCloth(on root: SCNNode) {
        if root.childNode(withName: "htSdsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdsCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSandstonePrairieCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdsBase(on root: SCNNode) {
        if root.childNode(withName: "htSdsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdsBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSandstonePrairieCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdsShadow(on root: SCNNode) {
        if root.childNode(withName: "htSdsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdsShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSandstonePrairieCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSandstonePrairieCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
