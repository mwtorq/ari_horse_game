import SceneKit
import UIKit

/// Soft HT SoftManeDetanglerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManeDetanglerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBOBlooms(on: root)
        addBBOStems(on: root)
        addBBOLeaves(on: root)
        addBBOBees(on: root)
        addBBODew(on: root)
        addBBOGrass(on: root)
        addBBOButterfly(on: root)
        addBBOStone(on: root)
        addBBOSoil(on: root)
        addBBOCloth(on: root)
        addBBOBase(on: root)
        addBBOShadow(on: root)
        polishSoftManeDetanglerMossCrestMaterials(on: root)
    }

    private static func addBBOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBOBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softManeDetanglerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBOStems(on root: SCNNode) {
        if root.childNode(withName: "htBBOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBOStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softManeDetanglerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBOLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softManeDetanglerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBOBees(on root: SCNNode) {
        if root.childNode(withName: "htBBOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBOBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softManeDetanglerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBODew(on root: SCNNode) {
        if root.childNode(withName: "htBBODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBODew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softManeDetanglerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBOGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softManeDetanglerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBOButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softManeDetanglerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBOStone(on root: SCNNode) {
        if root.childNode(withName: "htBBOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBOStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softManeDetanglerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBBOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBOSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softManeDetanglerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBBOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBOCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softManeDetanglerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBOBase(on root: SCNNode) {
        if root.childNode(withName: "htBBOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBOBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softManeDetanglerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBOShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softManeDetanglerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManeDetanglerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
