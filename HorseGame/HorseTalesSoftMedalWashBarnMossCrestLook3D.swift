import SceneKit
import UIKit

/// Soft HT SoftMedalWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQUBlooms(on: root)
        addIQUStems(on: root)
        addIQULeaves(on: root)
        addIQUBees(on: root)
        addIQUDew(on: root)
        addIQUGrass(on: root)
        addIQUButterfly(on: root)
        addIQUStone(on: root)
        addIQUSoil(on: root)
        addIQUCloth(on: root)
        addIQUBase(on: root)
        addIQUShadow(on: root)
        polishSoftMedalWashBarnMossCrestMaterials(on: root)
    }

    private static func addIQUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQUStems(on root: SCNNode) {
        if root.childNode(withName: "htIQUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQULeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQUBees(on root: SCNNode) {
        if root.childNode(withName: "htIQUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQUDew(on root: SCNNode) {
        if root.childNode(withName: "htIQUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQUGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQUStone(on root: SCNNode) {
        if root.childNode(withName: "htIQUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQUSoil(on root: SCNNode) {
        if root.childNode(withName: "htIQUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMedalWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQUCloth(on root: SCNNode) {
        if root.childNode(withName: "htIQUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMedalWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQUBase(on root: SCNNode) {
        if root.childNode(withName: "htIQUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMedalWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQUShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMedalWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
