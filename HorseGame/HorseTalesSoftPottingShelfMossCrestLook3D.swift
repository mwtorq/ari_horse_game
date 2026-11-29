import SceneKit
import UIKit

/// Soft HT SoftPottingShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPottingShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAeiBlooms(on: root)
        addAeiStems(on: root)
        addAeiLeaves(on: root)
        addAeiBees(on: root)
        addAeiDew(on: root)
        addAeiGrass(on: root)
        addAeiButterfly(on: root)
        addAeiStone(on: root)
        addAeiSoil(on: root)
        addAeiCloth(on: root)
        addAeiBase(on: root)
        addAeiShadow(on: root)
        polishSoftPottingShelfMossCrestMaterials(on: root)
    }

    private static func addAeiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAeiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeiBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPottingShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAeiStems(on root: SCNNode) {
        if root.childNode(withName: "htAeiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeiStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPottingShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAeiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAeiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeiLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPottingShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAeiBees(on root: SCNNode) {
        if root.childNode(withName: "htAeiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeiBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPottingShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAeiDew(on root: SCNNode) {
        if root.childNode(withName: "htAeiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeiDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPottingShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAeiGrass(on root: SCNNode) {
        if root.childNode(withName: "htAeiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeiGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPottingShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAeiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAeiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeiButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPottingShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAeiStone(on root: SCNNode) {
        if root.childNode(withName: "htAeiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeiStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPottingShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAeiSoil(on root: SCNNode) {
        if root.childNode(withName: "htAeiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeiSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPottingShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAeiCloth(on root: SCNNode) {
        if root.childNode(withName: "htAeiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeiCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPottingShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAeiBase(on root: SCNNode) {
        if root.childNode(withName: "htAeiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeiBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPottingShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAeiShadow(on root: SCNNode) {
        if root.childNode(withName: "htAeiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAeiShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPottingShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPottingShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
