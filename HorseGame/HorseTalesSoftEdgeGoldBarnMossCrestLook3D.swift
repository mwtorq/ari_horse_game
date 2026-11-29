import SceneKit
import UIKit

/// Soft HT SoftEdgeGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKJOBlooms(on: root)
        addKJOStems(on: root)
        addKJOLeaves(on: root)
        addKJOBees(on: root)
        addKJODew(on: root)
        addKJOGrass(on: root)
        addKJOButterfly(on: root)
        addKJOStone(on: root)
        addKJOSoil(on: root)
        addKJOCloth(on: root)
        addKJOBase(on: root)
        addKJOShadow(on: root)
        polishSoftEdgeGoldBarnMossCrestMaterials(on: root)
    }

    private static func addKJOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKJOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJOBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJOStems(on root: SCNNode) {
        if root.childNode(withName: "htKJOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJOStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKJOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJOLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKJOBees(on root: SCNNode) {
        if root.childNode(withName: "htKJOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJOBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJODew(on root: SCNNode) {
        if root.childNode(withName: "htKJODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJODew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKJOGrass(on root: SCNNode) {
        if root.childNode(withName: "htKJOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJOGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKJOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKJOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJOButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKJOStone(on root: SCNNode) {
        if root.childNode(withName: "htKJOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJOStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKJOSoil(on root: SCNNode) {
        if root.childNode(withName: "htKJOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJOSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdgeGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJOCloth(on root: SCNNode) {
        if root.childNode(withName: "htKJOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJOCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdgeGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJOBase(on root: SCNNode) {
        if root.childNode(withName: "htKJOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJOBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdgeGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKJOShadow(on root: SCNNode) {
        if root.childNode(withName: "htKJOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKJOShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEdgeGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
