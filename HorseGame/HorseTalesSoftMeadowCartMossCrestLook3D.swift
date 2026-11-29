import SceneKit
import UIKit

/// Soft HT SoftMeadowCartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMeadowCartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZOBlooms(on: root)
        addBZOStems(on: root)
        addBZOLeaves(on: root)
        addBZOBees(on: root)
        addBZODew(on: root)
        addBZOGrass(on: root)
        addBZOButterfly(on: root)
        addBZOStone(on: root)
        addBZOSoil(on: root)
        addBZOCloth(on: root)
        addBZOBase(on: root)
        addBZOShadow(on: root)
        polishSoftMeadowCartMossCrestMaterials(on: root)
    }

    private static func addBZOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZOBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softMeadowCartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZOStems(on root: SCNNode) {
        if root.childNode(withName: "htBZOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZOStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softMeadowCartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZOLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softMeadowCartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZOBees(on root: SCNNode) {
        if root.childNode(withName: "htBZOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZOBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softMeadowCartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZODew(on root: SCNNode) {
        if root.childNode(withName: "htBZODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZODew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softMeadowCartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZOGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softMeadowCartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZOButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softMeadowCartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZOStone(on root: SCNNode) {
        if root.childNode(withName: "htBZOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZOStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softMeadowCartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBZOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZOSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMeadowCartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBZOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZOCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMeadowCartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZOBase(on root: SCNNode) {
        if root.childNode(withName: "htBZOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZOBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMeadowCartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZOShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softMeadowCartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMeadowCartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
