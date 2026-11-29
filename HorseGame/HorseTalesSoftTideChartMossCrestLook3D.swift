import SceneKit
import UIKit

/// Soft HT SoftTideChartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTideChartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFtqBlooms(on: root)
        addFtqStems(on: root)
        addFtqLeaves(on: root)
        addFtqBees(on: root)
        addFtqDew(on: root)
        addFtqGrass(on: root)
        addFtqButterfly(on: root)
        addFtqStone(on: root)
        addFtqSoil(on: root)
        addFtqCloth(on: root)
        addFtqBase(on: root)
        addFtqShadow(on: root)
        polishSoftTideChartMossCrestMaterials(on: root)
    }

    private static func addFtqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFtqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtqBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTideChartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFtqStems(on root: SCNNode) {
        if root.childNode(withName: "htFtqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtqStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTideChartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFtqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFtqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtqLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTideChartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFtqBees(on root: SCNNode) {
        if root.childNode(withName: "htFtqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtqBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTideChartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFtqDew(on root: SCNNode) {
        if root.childNode(withName: "htFtqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtqDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTideChartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFtqGrass(on root: SCNNode) {
        if root.childNode(withName: "htFtqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtqGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTideChartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFtqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFtqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtqButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTideChartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFtqStone(on root: SCNNode) {
        if root.childNode(withName: "htFtqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtqStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTideChartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFtqSoil(on root: SCNNode) {
        if root.childNode(withName: "htFtqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtqSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTideChartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFtqCloth(on root: SCNNode) {
        if root.childNode(withName: "htFtqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtqCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTideChartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFtqBase(on root: SCNNode) {
        if root.childNode(withName: "htFtqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtqBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTideChartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFtqShadow(on root: SCNNode) {
        if root.childNode(withName: "htFtqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtqShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTideChartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTideChartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
