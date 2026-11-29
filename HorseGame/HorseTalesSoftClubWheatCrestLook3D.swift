import SceneKit
import UIKit

/// Soft HT SoftClubWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClubWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAiiBlooms(on: root)
        addAiiStems(on: root)
        addAiiLeaves(on: root)
        addAiiBees(on: root)
        addAiiDew(on: root)
        addAiiGrass(on: root)
        addAiiButterfly(on: root)
        addAiiStone(on: root)
        addAiiSoil(on: root)
        addAiiCloth(on: root)
        addAiiBase(on: root)
        addAiiShadow(on: root)
        polishSoftClubWheatCrestMaterials(on: root)
    }

    private static func addAiiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAiiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiiBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softClubWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAiiStems(on root: SCNNode) {
        if root.childNode(withName: "htAiiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiiStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softClubWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAiiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAiiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiiLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softClubWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAiiBees(on root: SCNNode) {
        if root.childNode(withName: "htAiiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiiBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softClubWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAiiDew(on root: SCNNode) {
        if root.childNode(withName: "htAiiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiiDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softClubWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAiiGrass(on root: SCNNode) {
        if root.childNode(withName: "htAiiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiiGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softClubWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAiiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAiiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiiButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softClubWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAiiStone(on root: SCNNode) {
        if root.childNode(withName: "htAiiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiiStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softClubWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAiiSoil(on root: SCNNode) {
        if root.childNode(withName: "htAiiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiiSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softClubWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAiiCloth(on root: SCNNode) {
        if root.childNode(withName: "htAiiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiiCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softClubWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAiiBase(on root: SCNNode) {
        if root.childNode(withName: "htAiiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiiBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softClubWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAiiShadow(on root: SCNNode) {
        if root.childNode(withName: "htAiiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAiiShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softClubWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClubWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
