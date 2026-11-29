import SceneKit
import UIKit

/// Soft HT SoftBrassBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrassBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTRBlooms(on: root)
        addCTRStems(on: root)
        addCTRLeaves(on: root)
        addCTRBees(on: root)
        addCTRDew(on: root)
        addCTRGrass(on: root)
        addCTRButterfly(on: root)
        addCTRStone(on: root)
        addCTRSoil(on: root)
        addCTRCloth(on: root)
        addCTRBase(on: root)
        addCTRShadow(on: root)
        polishSoftBrassBrushMossCrestMaterials(on: root)
    }

    private static func addCTRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTRBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrassBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTRStems(on root: SCNNode) {
        if root.childNode(withName: "htCTRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTRStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrassBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTRLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrassBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTRBees(on root: SCNNode) {
        if root.childNode(withName: "htCTRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTRBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrassBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTRDew(on root: SCNNode) {
        if root.childNode(withName: "htCTRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTRDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrassBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTRGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTRGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrassBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTRButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrassBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTRStone(on root: SCNNode) {
        if root.childNode(withName: "htCTRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTRStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrassBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTRSoil(on root: SCNNode) {
        if root.childNode(withName: "htCTRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTRSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBrassBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTRCloth(on root: SCNNode) {
        if root.childNode(withName: "htCTRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTRCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBrassBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTRBase(on root: SCNNode) {
        if root.childNode(withName: "htCTRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTRBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBrassBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTRShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTRShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBrassBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrassBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
