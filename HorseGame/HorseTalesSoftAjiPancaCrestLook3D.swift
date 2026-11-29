import SceneKit
import UIKit

/// Soft HT SoftAjiPancaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAjiPancaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAjpBlooms(on: root)
        addAjpStems(on: root)
        addAjpLeaves(on: root)
        addAjpBees(on: root)
        addAjpDew(on: root)
        addAjpGrass(on: root)
        addAjpButterfly(on: root)
        addAjpStone(on: root)
        addAjpSoil(on: root)
        addAjpCloth(on: root)
        addAjpBase(on: root)
        addAjpShadow(on: root)
        polishSoftAjiPancaCrestMaterials(on: root)
    }

    private static func addAjpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAjpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjpBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAjiPancaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAjpStems(on root: SCNNode) {
        if root.childNode(withName: "htAjpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjpStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAjiPancaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAjpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAjpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjpLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAjiPancaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAjpBees(on root: SCNNode) {
        if root.childNode(withName: "htAjpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjpBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAjiPancaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAjpDew(on root: SCNNode) {
        if root.childNode(withName: "htAjpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjpDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAjiPancaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAjpGrass(on root: SCNNode) {
        if root.childNode(withName: "htAjpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjpGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAjiPancaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAjpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAjpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjpButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAjiPancaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAjpStone(on root: SCNNode) {
        if root.childNode(withName: "htAjpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjpStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAjiPancaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAjpSoil(on root: SCNNode) {
        if root.childNode(withName: "htAjpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjpSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAjiPancaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAjpCloth(on root: SCNNode) {
        if root.childNode(withName: "htAjpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjpCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAjiPancaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAjpBase(on root: SCNNode) {
        if root.childNode(withName: "htAjpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjpBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAjiPancaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAjpShadow(on root: SCNNode) {
        if root.childNode(withName: "htAjpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAjpShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAjiPancaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAjiPancaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
