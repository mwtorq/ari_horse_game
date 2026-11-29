import SceneKit
import UIKit

/// Soft HT SoftScanToolCaseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScanToolCaseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDCBlooms(on: root)
        addEDCStems(on: root)
        addEDCLeaves(on: root)
        addEDCBees(on: root)
        addEDCDew(on: root)
        addEDCGrass(on: root)
        addEDCButterfly(on: root)
        addEDCStone(on: root)
        addEDCSoil(on: root)
        addEDCCloth(on: root)
        addEDCBase(on: root)
        addEDCShadow(on: root)
        polishSoftScanToolCaseMossCrestMaterials(on: root)
    }

    private static func addEDCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softScanToolCaseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDCStems(on root: SCNNode) {
        if root.childNode(withName: "htEDCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softScanToolCaseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softScanToolCaseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDCBees(on root: SCNNode) {
        if root.childNode(withName: "htEDCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softScanToolCaseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDCDew(on root: SCNNode) {
        if root.childNode(withName: "htEDCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softScanToolCaseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDCGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softScanToolCaseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softScanToolCaseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDCStone(on root: SCNNode) {
        if root.childNode(withName: "htEDCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softScanToolCaseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDCSoil(on root: SCNNode) {
        if root.childNode(withName: "htEDCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScanToolCaseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDCCloth(on root: SCNNode) {
        if root.childNode(withName: "htEDCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScanToolCaseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDCBase(on root: SCNNode) {
        if root.childNode(withName: "htEDCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScanToolCaseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDCShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScanToolCaseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScanToolCaseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
