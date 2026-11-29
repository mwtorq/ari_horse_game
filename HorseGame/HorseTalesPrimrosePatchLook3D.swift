import SceneKit
import UIKit

/// Soft HT PrimrosePatch accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPrimrosePatchLook3D {

    static func applyAll(on root: SCNNode) {
        addPrmBlooms(on: root)
        addPrmStems(on: root)
        addPrmLeaves(on: root)
        addPrmBees(on: root)
        addPrmDew(on: root)
        addPrmGrass(on: root)
        addPrmButterfly(on: root)
        addPrmStone(on: root)
        addPrmSoil(on: root)
        addPrmCloth(on: root)
        addPrmBase(on: root)
        addPrmShadow(on: root)
        polishPrimrosePatchMaterials(on: root)
    }

    private static func addPrmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPrmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrmBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.primrosePatchBloom(index: i)
            b.position = SCNVector3(p.x + 0.45 + Float(i % 4) * 0.12, 0.08, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrmStems(on root: SCNNode) {
        if root.childNode(withName: "htPrmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrmStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.primrosePatchStem(index: i)
            st.position = SCNVector3(p.x + 0.45 + Float(i % 4) * 0.12, 0.04, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPrmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPrmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrmLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.primrosePatchLeaf(index: i)
            l.position = SCNVector3(p.x + 0.4 + Float(i) * 0.12, 0.11, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPrmBees(on root: SCNNode) {
        if root.childNode(withName: "htPrmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrmBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.primrosePatchBee(index: i)
            b.position = SCNVector3(p.x + 0.55 + Float(i) * 0.12, 0.16, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrmDew(on root: SCNNode) {
        if root.childNode(withName: "htPrmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrmDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.primrosePatchDew(index: i)
            d.position = SCNVector3(p.x + 0.5 + Float(i) * 0.08, 0.05, p.z + 0.6000000000000001)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPrmGrass(on root: SCNNode) {
        if root.childNode(withName: "htPrmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrmGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.primrosePatchGrass(index: i)
            g.position = SCNVector3(p.x + 0.35 + Float(i) * 0.1, 0.1, p.z + 0.45000000000000007)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPrmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPrmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrmButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.primrosePatchButterfly(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.2, 0.22, p.z + 0.7000000000000001)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPrmStone(on root: SCNNode) {
        if root.childNode(withName: "htPrmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrmStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.primrosePatchStone(index: i)
            st.position = SCNVector3(p.x + 0.30000000000000004 + Float(i) * 0.18, 0.05, p.z + 0.7000000000000001)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPrmSoil(on root: SCNNode) {
        if root.childNode(withName: "htPrmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrmSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let so = GeometryKit3D.primrosePatchSoil()
        so.position = SCNVector3(p.x + 0.6, 0.03, p.z + 0.6000000000000001)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addPrmCloth(on root: SCNNode) {
        if root.childNode(withName: "htPrmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrmCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.primrosePatchCloth()
        c.position = SCNVector3(p.x + 0.6, 0.04, p.z + 0.6000000000000001)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addPrmBase(on root: SCNNode) {
        if root.childNode(withName: "htPrmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrmBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.primrosePatchBase()
        b.position = SCNVector3(p.x + 0.6, 0.01, p.z + 0.6000000000000001)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addPrmShadow(on root: SCNNode) {
        if root.childNode(withName: "htPrmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPrmShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.primrosePatchShadow()
        sh.position = SCNVector3(p.x + 0.6, 0.005, p.z + 0.6000000000000001)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishPrimrosePatchMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
