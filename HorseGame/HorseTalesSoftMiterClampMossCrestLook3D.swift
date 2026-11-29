import SceneKit
import UIKit

/// Soft HT SoftMiterClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMiterClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUUBlooms(on: root)
        addCUUStems(on: root)
        addCUULeaves(on: root)
        addCUUBees(on: root)
        addCUUDew(on: root)
        addCUUGrass(on: root)
        addCUUButterfly(on: root)
        addCUUStone(on: root)
        addCUUSoil(on: root)
        addCUUCloth(on: root)
        addCUUBase(on: root)
        addCUUShadow(on: root)
        polishSoftMiterClampMossCrestMaterials(on: root)
    }

    private static func addCUUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUUBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMiterClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUUStems(on root: SCNNode) {
        if root.childNode(withName: "htCUUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUUStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMiterClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUULeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMiterClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUUBees(on root: SCNNode) {
        if root.childNode(withName: "htCUUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUUBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMiterClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUUDew(on root: SCNNode) {
        if root.childNode(withName: "htCUUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUUDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMiterClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUUGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMiterClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUUButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMiterClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUUStone(on root: SCNNode) {
        if root.childNode(withName: "htCUUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUUStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMiterClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCUUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUUSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMiterClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCUUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUUCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMiterClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUUBase(on root: SCNNode) {
        if root.childNode(withName: "htCUUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUUBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMiterClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUUShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMiterClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMiterClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
