import SceneKit
import UIKit

/// Soft HT SoftHelmetHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHelmetHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBEFBlooms(on: root)
        addBEFStems(on: root)
        addBEFLeaves(on: root)
        addBEFBees(on: root)
        addBEFDew(on: root)
        addBEFGrass(on: root)
        addBEFButterfly(on: root)
        addBEFStone(on: root)
        addBEFSoil(on: root)
        addBEFCloth(on: root)
        addBEFBase(on: root)
        addBEFShadow(on: root)
        polishSoftHelmetHookMossCrestMaterials(on: root)
    }

    private static func addBEFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBEFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEFBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softHelmetHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEFStems(on root: SCNNode) {
        if root.childNode(withName: "htBEFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEFStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softHelmetHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBEFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEFLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softHelmetHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBEFBees(on root: SCNNode) {
        if root.childNode(withName: "htBEFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEFBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softHelmetHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEFDew(on root: SCNNode) {
        if root.childNode(withName: "htBEFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEFDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softHelmetHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBEFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBEFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEFGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softHelmetHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBEFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBEFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEFButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softHelmetHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEFStone(on root: SCNNode) {
        if root.childNode(withName: "htBEFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEFStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softHelmetHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBEFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEFSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHelmetHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBEFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEFCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHelmetHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEFBase(on root: SCNNode) {
        if root.childNode(withName: "htBEFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEFBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHelmetHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBEFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEFShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHelmetHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHelmetHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
