import SceneKit
import UIKit

/// Soft HT SoftCrossTieSignMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrossTieSignMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHDUBlooms(on: root)
        addHDUStems(on: root)
        addHDULeaves(on: root)
        addHDUBees(on: root)
        addHDUDew(on: root)
        addHDUGrass(on: root)
        addHDUButterfly(on: root)
        addHDUStone(on: root)
        addHDUSoil(on: root)
        addHDUCloth(on: root)
        addHDUBase(on: root)
        addHDUShadow(on: root)
        polishSoftCrossTieSignMossCrestMaterials(on: root)
    }

    private static func addHDUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHDUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrossTieSignMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDUStems(on root: SCNNode) {
        if root.childNode(withName: "htHDUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrossTieSignMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHDULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrossTieSignMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHDUBees(on root: SCNNode) {
        if root.childNode(withName: "htHDUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrossTieSignMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDUDew(on root: SCNNode) {
        if root.childNode(withName: "htHDUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrossTieSignMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHDUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHDUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrossTieSignMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHDUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHDUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrossTieSignMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHDUStone(on root: SCNNode) {
        if root.childNode(withName: "htHDUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrossTieSignMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHDUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHDUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrossTieSignMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHDUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrossTieSignMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDUBase(on root: SCNNode) {
        if root.childNode(withName: "htHDUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrossTieSignMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHDUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHDUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHDUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCrossTieSignMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrossTieSignMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
