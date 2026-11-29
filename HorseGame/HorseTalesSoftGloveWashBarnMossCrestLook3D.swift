import SceneKit
import UIKit

/// Soft HT SoftGloveWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIEUBlooms(on: root)
        addIEUStems(on: root)
        addIEULeaves(on: root)
        addIEUBees(on: root)
        addIEUDew(on: root)
        addIEUGrass(on: root)
        addIEUButterfly(on: root)
        addIEUStone(on: root)
        addIEUSoil(on: root)
        addIEUCloth(on: root)
        addIEUBase(on: root)
        addIEUShadow(on: root)
        polishSoftGloveWashBarnMossCrestMaterials(on: root)
    }

    private static func addIEUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIEUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEUBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEUStems(on root: SCNNode) {
        if root.childNode(withName: "htIEUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEUStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEULeaves(on root: SCNNode) {
        if root.childNode(withName: "htIEULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEULeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIEUBees(on root: SCNNode) {
        if root.childNode(withName: "htIEUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEUBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEUDew(on root: SCNNode) {
        if root.childNode(withName: "htIEUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEUDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIEUGrass(on root: SCNNode) {
        if root.childNode(withName: "htIEUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEUGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIEUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIEUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEUButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIEUStone(on root: SCNNode) {
        if root.childNode(withName: "htIEUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEUStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIEUSoil(on root: SCNNode) {
        if root.childNode(withName: "htIEUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEUSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGloveWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEUCloth(on root: SCNNode) {
        if root.childNode(withName: "htIEUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEUCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGloveWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEUBase(on root: SCNNode) {
        if root.childNode(withName: "htIEUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEUBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGloveWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIEUShadow(on root: SCNNode) {
        if root.childNode(withName: "htIEUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIEUShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGloveWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
