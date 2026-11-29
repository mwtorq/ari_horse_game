import SceneKit
import UIKit

/// Soft HT SoftBrushFenceJumpMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrushFenceJumpMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNRBlooms(on: root)
        addFNRStems(on: root)
        addFNRLeaves(on: root)
        addFNRBees(on: root)
        addFNRDew(on: root)
        addFNRGrass(on: root)
        addFNRButterfly(on: root)
        addFNRStone(on: root)
        addFNRSoil(on: root)
        addFNRCloth(on: root)
        addFNRBase(on: root)
        addFNRShadow(on: root)
        polishSoftBrushFenceJumpMossCrestMaterials(on: root)
    }

    private static func addFNRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrushFenceJumpMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNRStems(on root: SCNNode) {
        if root.childNode(withName: "htFNRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrushFenceJumpMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrushFenceJumpMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNRBees(on root: SCNNode) {
        if root.childNode(withName: "htFNRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrushFenceJumpMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNRDew(on root: SCNNode) {
        if root.childNode(withName: "htFNRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrushFenceJumpMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNRGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrushFenceJumpMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrushFenceJumpMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNRStone(on root: SCNNode) {
        if root.childNode(withName: "htFNRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrushFenceJumpMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNRSoil(on root: SCNNode) {
        if root.childNode(withName: "htFNRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBrushFenceJumpMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNRCloth(on root: SCNNode) {
        if root.childNode(withName: "htFNRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBrushFenceJumpMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNRBase(on root: SCNNode) {
        if root.childNode(withName: "htFNRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBrushFenceJumpMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNRShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBrushFenceJumpMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrushFenceJumpMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
