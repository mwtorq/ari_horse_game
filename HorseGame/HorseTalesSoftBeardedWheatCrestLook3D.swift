import SceneKit
import UIKit

/// Soft HT SoftBeardedWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeardedWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZiiBlooms(on: root)
        addZiiStems(on: root)
        addZiiLeaves(on: root)
        addZiiBees(on: root)
        addZiiDew(on: root)
        addZiiGrass(on: root)
        addZiiButterfly(on: root)
        addZiiStone(on: root)
        addZiiSoil(on: root)
        addZiiCloth(on: root)
        addZiiBase(on: root)
        addZiiShadow(on: root)
        polishSoftBeardedWheatCrestMaterials(on: root)
    }

    private static func addZiiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZiiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeardedWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZiiStems(on root: SCNNode) {
        if root.childNode(withName: "htZiiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeardedWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZiiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZiiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeardedWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZiiBees(on root: SCNNode) {
        if root.childNode(withName: "htZiiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeardedWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZiiDew(on root: SCNNode) {
        if root.childNode(withName: "htZiiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeardedWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZiiGrass(on root: SCNNode) {
        if root.childNode(withName: "htZiiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeardedWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZiiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZiiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeardedWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZiiStone(on root: SCNNode) {
        if root.childNode(withName: "htZiiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeardedWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZiiSoil(on root: SCNNode) {
        if root.childNode(withName: "htZiiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeardedWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZiiCloth(on root: SCNNode) {
        if root.childNode(withName: "htZiiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeardedWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZiiBase(on root: SCNNode) {
        if root.childNode(withName: "htZiiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeardedWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZiiShadow(on root: SCNNode) {
        if root.childNode(withName: "htZiiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZiiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeardedWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeardedWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
