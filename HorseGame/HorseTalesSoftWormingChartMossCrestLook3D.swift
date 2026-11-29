import SceneKit
import UIKit

/// Soft HT SoftWormingChartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWormingChartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDXBlooms(on: root)
        addBDXStems(on: root)
        addBDXLeaves(on: root)
        addBDXBees(on: root)
        addBDXDew(on: root)
        addBDXGrass(on: root)
        addBDXButterfly(on: root)
        addBDXStone(on: root)
        addBDXSoil(on: root)
        addBDXCloth(on: root)
        addBDXBase(on: root)
        addBDXShadow(on: root)
        polishSoftWormingChartMossCrestMaterials(on: root)
    }

    private static func addBDXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softWormingChartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDXStems(on root: SCNNode) {
        if root.childNode(withName: "htBDXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softWormingChartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softWormingChartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDXBees(on root: SCNNode) {
        if root.childNode(withName: "htBDXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softWormingChartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDXDew(on root: SCNNode) {
        if root.childNode(withName: "htBDXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softWormingChartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softWormingChartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softWormingChartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDXStone(on root: SCNNode) {
        if root.childNode(withName: "htBDXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softWormingChartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBDXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWormingChartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBDXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWormingChartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDXBase(on root: SCNNode) {
        if root.childNode(withName: "htBDXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWormingChartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWormingChartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWormingChartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
