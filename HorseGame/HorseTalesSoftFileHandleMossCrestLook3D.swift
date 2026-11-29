import SceneKit
import UIKit

/// Soft HT SoftFileHandleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFileHandleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTXBlooms(on: root)
        addCTXStems(on: root)
        addCTXLeaves(on: root)
        addCTXBees(on: root)
        addCTXDew(on: root)
        addCTXGrass(on: root)
        addCTXButterfly(on: root)
        addCTXStone(on: root)
        addCTXSoil(on: root)
        addCTXCloth(on: root)
        addCTXBase(on: root)
        addCTXShadow(on: root)
        polishSoftFileHandleMossCrestMaterials(on: root)
    }

    private static func addCTXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTXBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFileHandleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTXStems(on root: SCNNode) {
        if root.childNode(withName: "htCTXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTXStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFileHandleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTXLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFileHandleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTXBees(on root: SCNNode) {
        if root.childNode(withName: "htCTXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTXBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFileHandleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTXDew(on root: SCNNode) {
        if root.childNode(withName: "htCTXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTXDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFileHandleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTXGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFileHandleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTXButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFileHandleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTXStone(on root: SCNNode) {
        if root.childNode(withName: "htCTXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTXStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFileHandleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCTXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTXSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFileHandleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCTXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTXCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFileHandleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTXBase(on root: SCNNode) {
        if root.childNode(withName: "htCTXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTXBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFileHandleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTXShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFileHandleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFileHandleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
