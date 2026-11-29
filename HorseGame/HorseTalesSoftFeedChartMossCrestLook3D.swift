import SceneKit
import UIKit

/// Soft HT SoftFeedChartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedChartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDSBlooms(on: root)
        addBDSStems(on: root)
        addBDSLeaves(on: root)
        addBDSBees(on: root)
        addBDSDew(on: root)
        addBDSGrass(on: root)
        addBDSButterfly(on: root)
        addBDSStone(on: root)
        addBDSSoil(on: root)
        addBDSCloth(on: root)
        addBDSBase(on: root)
        addBDSShadow(on: root)
        polishSoftFeedChartMossCrestMaterials(on: root)
    }

    private static func addBDSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDSBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedChartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDSStems(on root: SCNNode) {
        if root.childNode(withName: "htBDSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDSStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedChartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDSLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedChartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDSBees(on root: SCNNode) {
        if root.childNode(withName: "htBDSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDSBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedChartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDSDew(on root: SCNNode) {
        if root.childNode(withName: "htBDSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDSDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedChartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDSGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDSGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedChartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDSButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedChartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDSStone(on root: SCNNode) {
        if root.childNode(withName: "htBDSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDSStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedChartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDSSoil(on root: SCNNode) {
        if root.childNode(withName: "htBDSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDSSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedChartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDSCloth(on root: SCNNode) {
        if root.childNode(withName: "htBDSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDSCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedChartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDSBase(on root: SCNNode) {
        if root.childNode(withName: "htBDSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDSBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedChartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDSShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDSShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFeedChartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedChartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
