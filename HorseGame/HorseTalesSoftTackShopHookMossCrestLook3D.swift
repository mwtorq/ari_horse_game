import SceneKit
import UIKit

/// Soft HT SoftTackShopHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackShopHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHAFBlooms(on: root)
        addHAFStems(on: root)
        addHAFLeaves(on: root)
        addHAFBees(on: root)
        addHAFDew(on: root)
        addHAFGrass(on: root)
        addHAFButterfly(on: root)
        addHAFStone(on: root)
        addHAFSoil(on: root)
        addHAFCloth(on: root)
        addHAFBase(on: root)
        addHAFShadow(on: root)
        polishSoftTackShopHookMossCrestMaterials(on: root)
    }

    private static func addHAFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHAFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackShopHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAFStems(on root: SCNNode) {
        if root.childNode(withName: "htHAFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackShopHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHAFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackShopHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHAFBees(on root: SCNNode) {
        if root.childNode(withName: "htHAFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackShopHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAFDew(on root: SCNNode) {
        if root.childNode(withName: "htHAFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackShopHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHAFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHAFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackShopHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHAFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHAFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackShopHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHAFStone(on root: SCNNode) {
        if root.childNode(withName: "htHAFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackShopHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHAFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHAFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackShopHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHAFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackShopHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAFBase(on root: SCNNode) {
        if root.childNode(withName: "htHAFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackShopHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHAFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHAFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHAFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackShopHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackShopHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
