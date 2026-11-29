import SceneKit
import UIKit

/// Soft HT SoftCascabelBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCascabelBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGssBlooms(on: root)
        addGssStems(on: root)
        addGssLeaves(on: root)
        addGssBees(on: root)
        addGssDew(on: root)
        addGssGrass(on: root)
        addGssButterfly(on: root)
        addGssStone(on: root)
        addGssSoil(on: root)
        addGssCloth(on: root)
        addGssBase(on: root)
        addGssShadow(on: root)
        polishSoftCascabelBloomCrestMaterials(on: root)
    }

    private static func addGssBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGssBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGssBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCascabelBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGssStems(on root: SCNNode) {
        if root.childNode(withName: "htGssStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGssStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCascabelBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGssLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGssLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGssLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCascabelBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGssBees(on root: SCNNode) {
        if root.childNode(withName: "htGssBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGssBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCascabelBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGssDew(on root: SCNNode) {
        if root.childNode(withName: "htGssDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGssDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCascabelBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGssGrass(on root: SCNNode) {
        if root.childNode(withName: "htGssGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGssGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCascabelBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGssButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGssButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGssButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCascabelBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGssStone(on root: SCNNode) {
        if root.childNode(withName: "htGssStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGssStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCascabelBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGssSoil(on root: SCNNode) {
        if root.childNode(withName: "htGssSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGssSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCascabelBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGssCloth(on root: SCNNode) {
        if root.childNode(withName: "htGssCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGssCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCascabelBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGssBase(on root: SCNNode) {
        if root.childNode(withName: "htGssBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGssBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCascabelBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGssShadow(on root: SCNNode) {
        if root.childNode(withName: "htGssShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGssShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCascabelBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCascabelBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
