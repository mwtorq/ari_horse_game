import SceneKit
import UIKit

/// Soft HT SoftSoftWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoftWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDiiBlooms(on: root)
        addDiiStems(on: root)
        addDiiLeaves(on: root)
        addDiiBees(on: root)
        addDiiDew(on: root)
        addDiiGrass(on: root)
        addDiiButterfly(on: root)
        addDiiStone(on: root)
        addDiiSoil(on: root)
        addDiiCloth(on: root)
        addDiiBase(on: root)
        addDiiShadow(on: root)
        polishSoftSoftWheatCrestMaterials(on: root)
    }

    private static func addDiiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDiiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiiBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoftWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDiiStems(on root: SCNNode) {
        if root.childNode(withName: "htDiiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiiStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoftWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDiiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDiiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiiLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoftWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDiiBees(on root: SCNNode) {
        if root.childNode(withName: "htDiiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiiBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoftWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDiiDew(on root: SCNNode) {
        if root.childNode(withName: "htDiiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiiDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoftWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDiiGrass(on root: SCNNode) {
        if root.childNode(withName: "htDiiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiiGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoftWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDiiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDiiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiiButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoftWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDiiStone(on root: SCNNode) {
        if root.childNode(withName: "htDiiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiiStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoftWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDiiSoil(on root: SCNNode) {
        if root.childNode(withName: "htDiiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiiSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSoftWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDiiCloth(on root: SCNNode) {
        if root.childNode(withName: "htDiiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiiCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSoftWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDiiBase(on root: SCNNode) {
        if root.childNode(withName: "htDiiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiiBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSoftWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDiiShadow(on root: SCNNode) {
        if root.childNode(withName: "htDiiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDiiShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSoftWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoftWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
