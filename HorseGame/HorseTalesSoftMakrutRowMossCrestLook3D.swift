import SceneKit
import UIKit

/// Soft HT SoftMakrutRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMakrutRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGXBlooms(on: root)
        addAGXStems(on: root)
        addAGXLeaves(on: root)
        addAGXBees(on: root)
        addAGXDew(on: root)
        addAGXGrass(on: root)
        addAGXButterfly(on: root)
        addAGXStone(on: root)
        addAGXSoil(on: root)
        addAGXCloth(on: root)
        addAGXBase(on: root)
        addAGXShadow(on: root)
        polishSoftMakrutRowMossCrestMaterials(on: root)
    }

    private static func addAGXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMakrutRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGXStems(on root: SCNNode) {
        if root.childNode(withName: "htAGXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMakrutRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMakrutRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGXBees(on root: SCNNode) {
        if root.childNode(withName: "htAGXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMakrutRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGXDew(on root: SCNNode) {
        if root.childNode(withName: "htAGXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMakrutRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGXGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMakrutRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMakrutRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGXStone(on root: SCNNode) {
        if root.childNode(withName: "htAGXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMakrutRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGXSoil(on root: SCNNode) {
        if root.childNode(withName: "htAGXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMakrutRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGXCloth(on root: SCNNode) {
        if root.childNode(withName: "htAGXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMakrutRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGXBase(on root: SCNNode) {
        if root.childNode(withName: "htAGXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMakrutRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGXShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMakrutRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMakrutRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
