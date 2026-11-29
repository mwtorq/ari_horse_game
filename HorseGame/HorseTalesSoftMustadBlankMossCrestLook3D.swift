import SceneKit
import UIKit

/// Soft HT SoftMustadBlankMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMustadBlankMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGXBlooms(on: root)
        addCGXStems(on: root)
        addCGXLeaves(on: root)
        addCGXBees(on: root)
        addCGXDew(on: root)
        addCGXGrass(on: root)
        addCGXButterfly(on: root)
        addCGXStone(on: root)
        addCGXSoil(on: root)
        addCGXCloth(on: root)
        addCGXBase(on: root)
        addCGXShadow(on: root)
        polishSoftMustadBlankMossCrestMaterials(on: root)
    }

    private static func addCGXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMustadBlankMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGXStems(on root: SCNNode) {
        if root.childNode(withName: "htCGXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMustadBlankMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMustadBlankMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGXBees(on root: SCNNode) {
        if root.childNode(withName: "htCGXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMustadBlankMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGXDew(on root: SCNNode) {
        if root.childNode(withName: "htCGXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMustadBlankMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGXGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMustadBlankMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMustadBlankMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGXStone(on root: SCNNode) {
        if root.childNode(withName: "htCGXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMustadBlankMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGXSoil(on root: SCNNode) {
        if root.childNode(withName: "htCGXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMustadBlankMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGXCloth(on root: SCNNode) {
        if root.childNode(withName: "htCGXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMustadBlankMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGXBase(on root: SCNNode) {
        if root.childNode(withName: "htCGXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMustadBlankMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGXShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMustadBlankMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMustadBlankMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
