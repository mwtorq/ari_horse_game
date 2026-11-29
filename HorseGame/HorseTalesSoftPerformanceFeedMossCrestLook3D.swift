import SceneKit
import UIKit

/// Soft HT SoftPerformanceFeedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPerformanceFeedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPUBlooms(on: root)
        addFPUStems(on: root)
        addFPULeaves(on: root)
        addFPUBees(on: root)
        addFPUDew(on: root)
        addFPUGrass(on: root)
        addFPUButterfly(on: root)
        addFPUStone(on: root)
        addFPUSoil(on: root)
        addFPUCloth(on: root)
        addFPUBase(on: root)
        addFPUShadow(on: root)
        polishSoftPerformanceFeedMossCrestMaterials(on: root)
    }

    private static func addFPUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPUBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPerformanceFeedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPUStems(on root: SCNNode) {
        if root.childNode(withName: "htFPUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPUStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPerformanceFeedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPULeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPULeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPerformanceFeedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPUBees(on root: SCNNode) {
        if root.childNode(withName: "htFPUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPUBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPerformanceFeedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPUDew(on root: SCNNode) {
        if root.childNode(withName: "htFPUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPUDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPerformanceFeedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPUGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPUGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPerformanceFeedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPUButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPerformanceFeedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPUStone(on root: SCNNode) {
        if root.childNode(withName: "htFPUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPUStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPerformanceFeedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPUSoil(on root: SCNNode) {
        if root.childNode(withName: "htFPUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPUSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPerformanceFeedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPUCloth(on root: SCNNode) {
        if root.childNode(withName: "htFPUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPUCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPerformanceFeedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPUBase(on root: SCNNode) {
        if root.childNode(withName: "htFPUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPUBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPerformanceFeedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPUShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPUShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPerformanceFeedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPerformanceFeedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
