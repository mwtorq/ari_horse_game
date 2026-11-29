import SceneKit
import UIKit

/// Soft HT SoftClayPrairieCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClayPrairieCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCpcBlooms(on: root)
        addCpcStems(on: root)
        addCpcLeaves(on: root)
        addCpcBees(on: root)
        addCpcDew(on: root)
        addCpcGrass(on: root)
        addCpcButterfly(on: root)
        addCpcStone(on: root)
        addCpcSoil(on: root)
        addCpcCloth(on: root)
        addCpcBase(on: root)
        addCpcShadow(on: root)
        polishSoftClayPrairieCrestMaterials(on: root)
    }

    private static func addCpcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCpcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpcBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softClayPrairieCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpcStems(on root: SCNNode) {
        if root.childNode(withName: "htCpcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpcStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softClayPrairieCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCpcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCpcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpcLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softClayPrairieCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCpcBees(on root: SCNNode) {
        if root.childNode(withName: "htCpcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpcBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softClayPrairieCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpcDew(on root: SCNNode) {
        if root.childNode(withName: "htCpcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpcDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softClayPrairieCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCpcGrass(on root: SCNNode) {
        if root.childNode(withName: "htCpcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpcGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softClayPrairieCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCpcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCpcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpcButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softClayPrairieCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpcStone(on root: SCNNode) {
        if root.childNode(withName: "htCpcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpcStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softClayPrairieCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCpcSoil(on root: SCNNode) {
        if root.childNode(withName: "htCpcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpcSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softClayPrairieCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpcCloth(on root: SCNNode) {
        if root.childNode(withName: "htCpcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpcCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softClayPrairieCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpcBase(on root: SCNNode) {
        if root.childNode(withName: "htCpcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpcBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softClayPrairieCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpcShadow(on root: SCNNode) {
        if root.childNode(withName: "htCpcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpcShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softClayPrairieCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClayPrairieCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
