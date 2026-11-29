import SceneKit
import UIKit

/// Soft HT SoftBitBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZRBlooms(on: root)
        addHZRStems(on: root)
        addHZRLeaves(on: root)
        addHZRBees(on: root)
        addHZRDew(on: root)
        addHZRGrass(on: root)
        addHZRButterfly(on: root)
        addHZRStone(on: root)
        addHZRSoil(on: root)
        addHZRCloth(on: root)
        addHZRBase(on: root)
        addHZRShadow(on: root)
        polishSoftBitBrushMossCrestMaterials(on: root)
    }

    private static func addHZRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZRStems(on root: SCNNode) {
        if root.childNode(withName: "htHZRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZRBees(on root: SCNNode) {
        if root.childNode(withName: "htHZRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZRDew(on root: SCNNode) {
        if root.childNode(withName: "htHZRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZRGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZRStone(on root: SCNNode) {
        if root.childNode(withName: "htHZRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZRSoil(on root: SCNNode) {
        if root.childNode(withName: "htHZRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBitBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZRCloth(on root: SCNNode) {
        if root.childNode(withName: "htHZRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBitBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZRBase(on root: SCNNode) {
        if root.childNode(withName: "htHZRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBitBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZRShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBitBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
