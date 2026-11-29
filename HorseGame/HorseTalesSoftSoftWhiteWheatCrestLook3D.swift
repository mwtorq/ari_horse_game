import SceneKit
import UIKit

/// Soft HT SoftSoftWhiteWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoftWhiteWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGiiBlooms(on: root)
        addGiiStems(on: root)
        addGiiLeaves(on: root)
        addGiiBees(on: root)
        addGiiDew(on: root)
        addGiiGrass(on: root)
        addGiiButterfly(on: root)
        addGiiStone(on: root)
        addGiiSoil(on: root)
        addGiiCloth(on: root)
        addGiiBase(on: root)
        addGiiShadow(on: root)
        polishSoftSoftWhiteWheatCrestMaterials(on: root)
    }

    private static func addGiiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGiiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiiBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoftWhiteWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGiiStems(on root: SCNNode) {
        if root.childNode(withName: "htGiiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiiStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoftWhiteWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGiiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGiiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiiLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoftWhiteWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGiiBees(on root: SCNNode) {
        if root.childNode(withName: "htGiiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiiBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoftWhiteWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGiiDew(on root: SCNNode) {
        if root.childNode(withName: "htGiiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiiDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoftWhiteWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGiiGrass(on root: SCNNode) {
        if root.childNode(withName: "htGiiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiiGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoftWhiteWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGiiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGiiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiiButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoftWhiteWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGiiStone(on root: SCNNode) {
        if root.childNode(withName: "htGiiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiiStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoftWhiteWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGiiSoil(on root: SCNNode) {
        if root.childNode(withName: "htGiiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiiSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSoftWhiteWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGiiCloth(on root: SCNNode) {
        if root.childNode(withName: "htGiiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiiCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSoftWhiteWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGiiBase(on root: SCNNode) {
        if root.childNode(withName: "htGiiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiiBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSoftWhiteWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGiiShadow(on root: SCNNode) {
        if root.childNode(withName: "htGiiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiiShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSoftWhiteWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoftWhiteWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
