import SceneKit
import UIKit

/// Soft HT SoftLipGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKUBlooms(on: root)
        addKKUStems(on: root)
        addKKULeaves(on: root)
        addKKUBees(on: root)
        addKKUDew(on: root)
        addKKUGrass(on: root)
        addKKUButterfly(on: root)
        addKKUStone(on: root)
        addKKUSoil(on: root)
        addKKUCloth(on: root)
        addKKUBase(on: root)
        addKKUShadow(on: root)
        polishSoftLipGoldBarnMossCrestMaterials(on: root)
    }

    private static func addKKUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKUStems(on root: SCNNode) {
        if root.childNode(withName: "htKKUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKULeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKUBees(on root: SCNNode) {
        if root.childNode(withName: "htKKUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKUDew(on root: SCNNode) {
        if root.childNode(withName: "htKKUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKUGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKUStone(on root: SCNNode) {
        if root.childNode(withName: "htKKUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKUSoil(on root: SCNNode) {
        if root.childNode(withName: "htKKUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLipGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKUCloth(on root: SCNNode) {
        if root.childNode(withName: "htKKUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLipGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKUBase(on root: SCNNode) {
        if root.childNode(withName: "htKKUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLipGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKUShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLipGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
