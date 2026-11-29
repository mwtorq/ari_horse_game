import SceneKit
import UIKit

/// Soft HT SoftStrawberryRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrawberryRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKUBlooms(on: root)
        addAKUStems(on: root)
        addAKULeaves(on: root)
        addAKUBees(on: root)
        addAKUDew(on: root)
        addAKUGrass(on: root)
        addAKUButterfly(on: root)
        addAKUStone(on: root)
        addAKUSoil(on: root)
        addAKUCloth(on: root)
        addAKUBase(on: root)
        addAKUShadow(on: root)
        polishSoftStrawberryRowMossCrestMaterials(on: root)
    }

    private static func addAKUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKUBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrawberryRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKUStems(on root: SCNNode) {
        if root.childNode(withName: "htAKUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKUStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrawberryRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKULeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKULeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrawberryRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKUBees(on root: SCNNode) {
        if root.childNode(withName: "htAKUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKUBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrawberryRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKUDew(on root: SCNNode) {
        if root.childNode(withName: "htAKUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKUDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrawberryRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKUGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKUGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrawberryRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKUButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrawberryRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKUStone(on root: SCNNode) {
        if root.childNode(withName: "htAKUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKUStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrawberryRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKUSoil(on root: SCNNode) {
        if root.childNode(withName: "htAKUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKUSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStrawberryRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKUCloth(on root: SCNNode) {
        if root.childNode(withName: "htAKUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKUCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStrawberryRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKUBase(on root: SCNNode) {
        if root.childNode(withName: "htAKUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKUBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStrawberryRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKUShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKUShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStrawberryRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrawberryRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
