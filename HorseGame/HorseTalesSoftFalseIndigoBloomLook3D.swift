import SceneKit
import UIKit

/// Soft HT SoftFalseIndigoBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFalseIndigoBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addFibBlooms(on: root)
        addFibStems(on: root)
        addFibLeaves(on: root)
        addFibBees(on: root)
        addFibDew(on: root)
        addFibGrass(on: root)
        addFibButterfly(on: root)
        addFibStone(on: root)
        addFibSoil(on: root)
        addFibCloth(on: root)
        addFibBase(on: root)
        addFibShadow(on: root)
        polishSoftFalseIndigoBloomMaterials(on: root)
    }

    private static func addFibBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFibBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFibBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFalseIndigoBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFibStems(on root: SCNNode) {
        if root.childNode(withName: "htFibStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFibStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFalseIndigoBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFibLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFibLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFibLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFalseIndigoBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.53)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFibBees(on root: SCNNode) {
        if root.childNode(withName: "htFibBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFibBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFalseIndigoBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFibDew(on root: SCNNode) {
        if root.childNode(withName: "htFibDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFibDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFalseIndigoBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.63)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFibGrass(on root: SCNNode) {
        if root.childNode(withName: "htFibGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFibGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFalseIndigoBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.48)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFibButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFibButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFibButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFalseIndigoBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.73)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFibStone(on root: SCNNode) {
        if root.childNode(withName: "htFibStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFibStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFalseIndigoBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.73)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFibSoil(on root: SCNNode) {
        if root.childNode(withName: "htFibSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFibSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseIndigoBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFibCloth(on root: SCNNode) {
        if root.childNode(withName: "htFibCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFibCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseIndigoBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFibBase(on root: SCNNode) {
        if root.childNode(withName: "htFibBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFibBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseIndigoBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFibShadow(on root: SCNNode) {
        if root.childNode(withName: "htFibShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFibShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseIndigoBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFalseIndigoBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
