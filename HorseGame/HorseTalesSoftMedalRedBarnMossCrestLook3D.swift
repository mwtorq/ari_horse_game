import SceneKit
import UIKit

/// Soft HT SoftMedalRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQEBlooms(on: root)
        addIQEStems(on: root)
        addIQELeaves(on: root)
        addIQEBees(on: root)
        addIQEDew(on: root)
        addIQEGrass(on: root)
        addIQEButterfly(on: root)
        addIQEStone(on: root)
        addIQESoil(on: root)
        addIQECloth(on: root)
        addIQEBase(on: root)
        addIQEShadow(on: root)
        polishSoftMedalRedBarnMossCrestMaterials(on: root)
    }

    private static func addIQEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQEStems(on root: SCNNode) {
        if root.childNode(withName: "htIQEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQELeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQEBees(on root: SCNNode) {
        if root.childNode(withName: "htIQEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQEDew(on root: SCNNode) {
        if root.childNode(withName: "htIQEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQEGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQEStone(on root: SCNNode) {
        if root.childNode(withName: "htIQEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQESoil(on root: SCNNode) {
        if root.childNode(withName: "htIQESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMedalRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQECloth(on root: SCNNode) {
        if root.childNode(withName: "htIQECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMedalRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQEBase(on root: SCNNode) {
        if root.childNode(withName: "htIQEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMedalRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQEShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softMedalRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
