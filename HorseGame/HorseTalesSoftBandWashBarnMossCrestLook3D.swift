import SceneKit
import UIKit

/// Soft HT SoftBandWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKMUBlooms(on: root)
        addKMUStems(on: root)
        addKMULeaves(on: root)
        addKMUBees(on: root)
        addKMUDew(on: root)
        addKMUGrass(on: root)
        addKMUButterfly(on: root)
        addKMUStone(on: root)
        addKMUSoil(on: root)
        addKMUCloth(on: root)
        addKMUBase(on: root)
        addKMUShadow(on: root)
        polishSoftBandWashBarnMossCrestMaterials(on: root)
    }

    private static func addKMUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKMUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMUStems(on root: SCNNode) {
        if root.childNode(withName: "htKMUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMULeaves(on root: SCNNode) {
        if root.childNode(withName: "htKMULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKMUBees(on root: SCNNode) {
        if root.childNode(withName: "htKMUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMUDew(on root: SCNNode) {
        if root.childNode(withName: "htKMUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKMUGrass(on root: SCNNode) {
        if root.childNode(withName: "htKMUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKMUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKMUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMUStone(on root: SCNNode) {
        if root.childNode(withName: "htKMUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMUSoil(on root: SCNNode) {
        if root.childNode(withName: "htKMUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMUCloth(on root: SCNNode) {
        if root.childNode(withName: "htKMUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMUBase(on root: SCNNode) {
        if root.childNode(withName: "htKMUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMUShadow(on root: SCNNode) {
        if root.childNode(withName: "htKMUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
