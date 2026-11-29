import SceneKit
import UIKit

/// Soft HT SoftProsoMilletRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftProsoMilletRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAEUBlooms(on: root)
        addAEUStems(on: root)
        addAEULeaves(on: root)
        addAEUBees(on: root)
        addAEUDew(on: root)
        addAEUGrass(on: root)
        addAEUButterfly(on: root)
        addAEUStone(on: root)
        addAEUSoil(on: root)
        addAEUCloth(on: root)
        addAEUBase(on: root)
        addAEUShadow(on: root)
        polishSoftProsoMilletRowMossCrestMaterials(on: root)
    }

    private static func addAEUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAEUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEUBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softProsoMilletRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEUStems(on root: SCNNode) {
        if root.childNode(withName: "htAEUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEUStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softProsoMilletRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEULeaves(on root: SCNNode) {
        if root.childNode(withName: "htAEULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEULeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softProsoMilletRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAEUBees(on root: SCNNode) {
        if root.childNode(withName: "htAEUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEUBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softProsoMilletRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEUDew(on root: SCNNode) {
        if root.childNode(withName: "htAEUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEUDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softProsoMilletRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAEUGrass(on root: SCNNode) {
        if root.childNode(withName: "htAEUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEUGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softProsoMilletRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAEUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAEUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEUButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softProsoMilletRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEUStone(on root: SCNNode) {
        if root.childNode(withName: "htAEUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEUStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softProsoMilletRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEUSoil(on root: SCNNode) {
        if root.childNode(withName: "htAEUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEUSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softProsoMilletRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEUCloth(on root: SCNNode) {
        if root.childNode(withName: "htAEUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEUCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softProsoMilletRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEUBase(on root: SCNNode) {
        if root.childNode(withName: "htAEUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEUBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softProsoMilletRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEUShadow(on root: SCNNode) {
        if root.childNode(withName: "htAEUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEUShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softProsoMilletRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftProsoMilletRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
