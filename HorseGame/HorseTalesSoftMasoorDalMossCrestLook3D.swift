import SceneKit
import UIKit

/// Soft HT SoftMasoorDalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMasoorDalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACXBlooms(on: root)
        addACXStems(on: root)
        addACXLeaves(on: root)
        addACXBees(on: root)
        addACXDew(on: root)
        addACXGrass(on: root)
        addACXButterfly(on: root)
        addACXStone(on: root)
        addACXSoil(on: root)
        addACXCloth(on: root)
        addACXBase(on: root)
        addACXShadow(on: root)
        polishSoftMasoorDalMossCrestMaterials(on: root)
    }

    private static func addACXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMasoorDalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACXStems(on root: SCNNode) {
        if root.childNode(withName: "htACXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMasoorDalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htACXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMasoorDalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACXBees(on root: SCNNode) {
        if root.childNode(withName: "htACXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMasoorDalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACXDew(on root: SCNNode) {
        if root.childNode(withName: "htACXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMasoorDalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACXGrass(on root: SCNNode) {
        if root.childNode(withName: "htACXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMasoorDalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMasoorDalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACXStone(on root: SCNNode) {
        if root.childNode(withName: "htACXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMasoorDalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACXSoil(on root: SCNNode) {
        if root.childNode(withName: "htACXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMasoorDalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACXCloth(on root: SCNNode) {
        if root.childNode(withName: "htACXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMasoorDalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACXBase(on root: SCNNode) {
        if root.childNode(withName: "htACXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMasoorDalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACXShadow(on root: SCNNode) {
        if root.childNode(withName: "htACXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMasoorDalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMasoorDalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
