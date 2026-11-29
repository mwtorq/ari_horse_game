import SceneKit
import UIKit

/// Soft HT SoftHoofPickShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofPickShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGALBlooms(on: root)
        addGALStems(on: root)
        addGALLeaves(on: root)
        addGALBees(on: root)
        addGALDew(on: root)
        addGALGrass(on: root)
        addGALButterfly(on: root)
        addGALStone(on: root)
        addGALSoil(on: root)
        addGALCloth(on: root)
        addGALBase(on: root)
        addGALShadow(on: root)
        polishSoftHoofPickShowMossCrestMaterials(on: root)
    }

    private static func addGALBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGALBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGALBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofPickShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGALStems(on root: SCNNode) {
        if root.childNode(withName: "htGALStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGALStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofPickShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGALLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGALLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGALLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofPickShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGALBees(on root: SCNNode) {
        if root.childNode(withName: "htGALBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGALBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofPickShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGALDew(on root: SCNNode) {
        if root.childNode(withName: "htGALDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGALDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofPickShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGALGrass(on root: SCNNode) {
        if root.childNode(withName: "htGALGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGALGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofPickShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGALButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGALButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGALButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofPickShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGALStone(on root: SCNNode) {
        if root.childNode(withName: "htGALStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGALStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofPickShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGALSoil(on root: SCNNode) {
        if root.childNode(withName: "htGALSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGALSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHoofPickShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGALCloth(on root: SCNNode) {
        if root.childNode(withName: "htGALCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGALCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHoofPickShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGALBase(on root: SCNNode) {
        if root.childNode(withName: "htGALBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGALBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHoofPickShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGALShadow(on root: SCNNode) {
        if root.childNode(withName: "htGALShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGALShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softHoofPickShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofPickShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
