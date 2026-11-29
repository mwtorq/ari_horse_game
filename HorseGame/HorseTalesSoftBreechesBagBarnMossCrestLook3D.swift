import SceneKit
import UIKit

/// Soft HT SoftBreechesBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreechesBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIHUBlooms(on: root)
        addIHUStems(on: root)
        addIHULeaves(on: root)
        addIHUBees(on: root)
        addIHUDew(on: root)
        addIHUGrass(on: root)
        addIHUButterfly(on: root)
        addIHUStone(on: root)
        addIHUSoil(on: root)
        addIHUCloth(on: root)
        addIHUBase(on: root)
        addIHUShadow(on: root)
        polishSoftBreechesBagBarnMossCrestMaterials(on: root)
    }

    private static func addIHUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIHUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreechesBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHUStems(on root: SCNNode) {
        if root.childNode(withName: "htIHUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreechesBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHULeaves(on root: SCNNode) {
        if root.childNode(withName: "htIHULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreechesBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIHUBees(on root: SCNNode) {
        if root.childNode(withName: "htIHUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreechesBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHUDew(on root: SCNNode) {
        if root.childNode(withName: "htIHUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreechesBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIHUGrass(on root: SCNNode) {
        if root.childNode(withName: "htIHUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreechesBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIHUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIHUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreechesBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIHUStone(on root: SCNNode) {
        if root.childNode(withName: "htIHUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreechesBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIHUSoil(on root: SCNNode) {
        if root.childNode(withName: "htIHUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechesBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHUCloth(on root: SCNNode) {
        if root.childNode(withName: "htIHUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechesBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHUBase(on root: SCNNode) {
        if root.childNode(withName: "htIHUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechesBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIHUShadow(on root: SCNNode) {
        if root.childNode(withName: "htIHUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIHUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBreechesBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreechesBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
