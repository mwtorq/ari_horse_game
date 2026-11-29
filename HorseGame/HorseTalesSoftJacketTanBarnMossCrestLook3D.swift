import SceneKit
import UIKit

/// Soft HT SoftJacketTanBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketTanBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJUBlooms(on: root)
        addIJUStems(on: root)
        addIJULeaves(on: root)
        addIJUBees(on: root)
        addIJUDew(on: root)
        addIJUGrass(on: root)
        addIJUButterfly(on: root)
        addIJUStone(on: root)
        addIJUSoil(on: root)
        addIJUCloth(on: root)
        addIJUBase(on: root)
        addIJUShadow(on: root)
        polishSoftJacketTanBarnMossCrestMaterials(on: root)
    }

    private static func addIJUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJUBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketTanBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJUStems(on root: SCNNode) {
        if root.childNode(withName: "htIJUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJUStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketTanBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJULeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJULeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketTanBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJUBees(on root: SCNNode) {
        if root.childNode(withName: "htIJUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJUBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketTanBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJUDew(on root: SCNNode) {
        if root.childNode(withName: "htIJUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJUDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketTanBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJUGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJUGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketTanBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJUButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketTanBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJUStone(on root: SCNNode) {
        if root.childNode(withName: "htIJUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJUStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketTanBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJUSoil(on root: SCNNode) {
        if root.childNode(withName: "htIJUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJUSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJacketTanBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJUCloth(on root: SCNNode) {
        if root.childNode(withName: "htIJUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJUCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJacketTanBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJUBase(on root: SCNNode) {
        if root.childNode(withName: "htIJUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJUBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJacketTanBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJUShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJUShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJacketTanBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketTanBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
