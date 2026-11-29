import SceneKit
import UIKit

/// Soft HT SoftMartingaleSoapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleSoapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXXBlooms(on: root)
        addHXXStems(on: root)
        addHXXLeaves(on: root)
        addHXXBees(on: root)
        addHXXDew(on: root)
        addHXXGrass(on: root)
        addHXXButterfly(on: root)
        addHXXStone(on: root)
        addHXXSoil(on: root)
        addHXXCloth(on: root)
        addHXXBase(on: root)
        addHXXShadow(on: root)
        polishSoftMartingaleSoapMossCrestMaterials(on: root)
    }

    private static func addHXXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleSoapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXXStems(on root: SCNNode) {
        if root.childNode(withName: "htHXXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleSoapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleSoapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXXBees(on root: SCNNode) {
        if root.childNode(withName: "htHXXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleSoapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXXDew(on root: SCNNode) {
        if root.childNode(withName: "htHXXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleSoapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleSoapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleSoapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXXStone(on root: SCNNode) {
        if root.childNode(withName: "htHXXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleSoapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHXXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMartingaleSoapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHXXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMartingaleSoapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXXBase(on root: SCNNode) {
        if root.childNode(withName: "htHXXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMartingaleSoapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMartingaleSoapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleSoapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
