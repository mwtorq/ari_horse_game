import SceneKit
import UIKit

/// Soft HT SoftTrailBootProMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailBootProMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCHWBlooms(on: root)
        addCHWStems(on: root)
        addCHWLeaves(on: root)
        addCHWBees(on: root)
        addCHWDew(on: root)
        addCHWGrass(on: root)
        addCHWButterfly(on: root)
        addCHWStone(on: root)
        addCHWSoil(on: root)
        addCHWCloth(on: root)
        addCHWBase(on: root)
        addCHWShadow(on: root)
        polishSoftTrailBootProMossCrestMaterials(on: root)
    }

    private static func addCHWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCHWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHWBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailBootProMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHWStems(on root: SCNNode) {
        if root.childNode(withName: "htCHWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHWStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailBootProMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCHWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHWLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailBootProMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCHWBees(on root: SCNNode) {
        if root.childNode(withName: "htCHWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHWBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailBootProMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHWDew(on root: SCNNode) {
        if root.childNode(withName: "htCHWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHWDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailBootProMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCHWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCHWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHWGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailBootProMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCHWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCHWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHWButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailBootProMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCHWStone(on root: SCNNode) {
        if root.childNode(withName: "htCHWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHWStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailBootProMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCHWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCHWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHWSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrailBootProMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCHWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHWCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrailBootProMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHWBase(on root: SCNNode) {
        if root.childNode(withName: "htCHWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHWBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrailBootProMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCHWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCHWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCHWShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrailBootProMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailBootProMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
