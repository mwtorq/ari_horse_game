import SceneKit
import UIKit

/// Soft HT SoftMaskingPaperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMaskingPaperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEOPBlooms(on: root)
        addEOPStems(on: root)
        addEOPLeaves(on: root)
        addEOPBees(on: root)
        addEOPDew(on: root)
        addEOPGrass(on: root)
        addEOPButterfly(on: root)
        addEOPStone(on: root)
        addEOPSoil(on: root)
        addEOPCloth(on: root)
        addEOPBase(on: root)
        addEOPShadow(on: root)
        polishSoftMaskingPaperMossCrestMaterials(on: root)
    }

    private static func addEOPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEOPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMaskingPaperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOPStems(on root: SCNNode) {
        if root.childNode(withName: "htEOPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMaskingPaperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEOPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMaskingPaperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEOPBees(on root: SCNNode) {
        if root.childNode(withName: "htEOPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMaskingPaperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOPDew(on root: SCNNode) {
        if root.childNode(withName: "htEOPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMaskingPaperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEOPGrass(on root: SCNNode) {
        if root.childNode(withName: "htEOPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMaskingPaperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEOPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEOPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMaskingPaperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOPStone(on root: SCNNode) {
        if root.childNode(withName: "htEOPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMaskingPaperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOPSoil(on root: SCNNode) {
        if root.childNode(withName: "htEOPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMaskingPaperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOPCloth(on root: SCNNode) {
        if root.childNode(withName: "htEOPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMaskingPaperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOPBase(on root: SCNNode) {
        if root.childNode(withName: "htEOPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMaskingPaperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOPShadow(on root: SCNNode) {
        if root.childNode(withName: "htEOPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMaskingPaperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMaskingPaperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
