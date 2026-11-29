import SceneKit
import UIKit

/// Soft HT SoftGardeniaBedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGardeniaBedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAOCBlooms(on: root)
        addAOCStems(on: root)
        addAOCLeaves(on: root)
        addAOCBees(on: root)
        addAOCDew(on: root)
        addAOCGrass(on: root)
        addAOCButterfly(on: root)
        addAOCStone(on: root)
        addAOCSoil(on: root)
        addAOCCloth(on: root)
        addAOCBase(on: root)
        addAOCShadow(on: root)
        polishSoftGardeniaBedMossCrestMaterials(on: root)
    }

    private static func addAOCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAOCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGardeniaBedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOCStems(on root: SCNNode) {
        if root.childNode(withName: "htAOCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGardeniaBedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAOCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGardeniaBedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAOCBees(on root: SCNNode) {
        if root.childNode(withName: "htAOCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGardeniaBedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOCDew(on root: SCNNode) {
        if root.childNode(withName: "htAOCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGardeniaBedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAOCGrass(on root: SCNNode) {
        if root.childNode(withName: "htAOCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGardeniaBedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAOCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAOCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGardeniaBedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOCStone(on root: SCNNode) {
        if root.childNode(withName: "htAOCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGardeniaBedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOCSoil(on root: SCNNode) {
        if root.childNode(withName: "htAOCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGardeniaBedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOCCloth(on root: SCNNode) {
        if root.childNode(withName: "htAOCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGardeniaBedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOCBase(on root: SCNNode) {
        if root.childNode(withName: "htAOCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGardeniaBedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOCShadow(on root: SCNNode) {
        if root.childNode(withName: "htAOCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGardeniaBedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGardeniaBedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
