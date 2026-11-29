import SceneKit
import UIKit

/// Soft HT SoftCodLiverOilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCodLiverOilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBSVBlooms(on: root)
        addBSVStems(on: root)
        addBSVLeaves(on: root)
        addBSVBees(on: root)
        addBSVDew(on: root)
        addBSVGrass(on: root)
        addBSVButterfly(on: root)
        addBSVStone(on: root)
        addBSVSoil(on: root)
        addBSVCloth(on: root)
        addBSVBase(on: root)
        addBSVShadow(on: root)
        polishSoftCodLiverOilMossCrestMaterials(on: root)
    }

    private static func addBSVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBSVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSVBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCodLiverOilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSVStems(on root: SCNNode) {
        if root.childNode(withName: "htBSVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSVStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCodLiverOilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBSVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSVLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCodLiverOilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBSVBees(on root: SCNNode) {
        if root.childNode(withName: "htBSVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSVBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCodLiverOilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSVDew(on root: SCNNode) {
        if root.childNode(withName: "htBSVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSVDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCodLiverOilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBSVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBSVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSVGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCodLiverOilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBSVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBSVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSVButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCodLiverOilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBSVStone(on root: SCNNode) {
        if root.childNode(withName: "htBSVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSVStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCodLiverOilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBSVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBSVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSVSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCodLiverOilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBSVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSVCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCodLiverOilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSVBase(on root: SCNNode) {
        if root.childNode(withName: "htBSVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSVBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCodLiverOilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBSVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBSVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBSVShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCodLiverOilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCodLiverOilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
