import SceneKit
import UIKit

/// Soft HT SoftLatiteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLatiteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBwiBlooms(on: root)
        addBwiStems(on: root)
        addBwiLeaves(on: root)
        addBwiBees(on: root)
        addBwiDew(on: root)
        addBwiGrass(on: root)
        addBwiButterfly(on: root)
        addBwiStone(on: root)
        addBwiSoil(on: root)
        addBwiCloth(on: root)
        addBwiBase(on: root)
        addBwiShadow(on: root)
        polishSoftLatiteMossCrestMaterials(on: root)
    }

    private static func addBwiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBwiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLatiteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBwiStems(on root: SCNNode) {
        if root.childNode(withName: "htBwiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLatiteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBwiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBwiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLatiteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBwiBees(on root: SCNNode) {
        if root.childNode(withName: "htBwiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLatiteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBwiDew(on root: SCNNode) {
        if root.childNode(withName: "htBwiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLatiteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBwiGrass(on root: SCNNode) {
        if root.childNode(withName: "htBwiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLatiteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBwiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBwiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLatiteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBwiStone(on root: SCNNode) {
        if root.childNode(withName: "htBwiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLatiteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBwiSoil(on root: SCNNode) {
        if root.childNode(withName: "htBwiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLatiteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBwiCloth(on root: SCNNode) {
        if root.childNode(withName: "htBwiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLatiteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBwiBase(on root: SCNNode) {
        if root.childNode(withName: "htBwiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLatiteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBwiShadow(on root: SCNNode) {
        if root.childNode(withName: "htBwiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBwiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLatiteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLatiteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
