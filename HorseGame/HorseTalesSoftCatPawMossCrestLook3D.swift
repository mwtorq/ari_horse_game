import SceneKit
import UIKit

/// Soft HT SoftCatPawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCatPawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDAVBlooms(on: root)
        addDAVStems(on: root)
        addDAVLeaves(on: root)
        addDAVBees(on: root)
        addDAVDew(on: root)
        addDAVGrass(on: root)
        addDAVButterfly(on: root)
        addDAVStone(on: root)
        addDAVSoil(on: root)
        addDAVCloth(on: root)
        addDAVBase(on: root)
        addDAVShadow(on: root)
        polishSoftCatPawMossCrestMaterials(on: root)
    }

    private static func addDAVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDAVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAVBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCatPawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAVStems(on root: SCNNode) {
        if root.childNode(withName: "htDAVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAVStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCatPawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDAVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAVLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCatPawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDAVBees(on root: SCNNode) {
        if root.childNode(withName: "htDAVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAVBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCatPawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAVDew(on root: SCNNode) {
        if root.childNode(withName: "htDAVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAVDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCatPawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDAVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDAVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAVGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCatPawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDAVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDAVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAVButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCatPawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAVStone(on root: SCNNode) {
        if root.childNode(withName: "htDAVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAVStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCatPawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDAVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAVSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCatPawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDAVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAVCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCatPawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAVBase(on root: SCNNode) {
        if root.childNode(withName: "htDAVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAVBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCatPawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDAVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAVShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCatPawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCatPawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
