import SceneKit
import UIKit

/// Soft HT SoftAukletBurrowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAukletBurrowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBLVBlooms(on: root)
        addBLVStems(on: root)
        addBLVLeaves(on: root)
        addBLVBees(on: root)
        addBLVDew(on: root)
        addBLVGrass(on: root)
        addBLVButterfly(on: root)
        addBLVStone(on: root)
        addBLVSoil(on: root)
        addBLVCloth(on: root)
        addBLVBase(on: root)
        addBLVShadow(on: root)
        polishSoftAukletBurrowMossCrestMaterials(on: root)
    }

    private static func addBLVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBLVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAukletBurrowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLVStems(on root: SCNNode) {
        if root.childNode(withName: "htBLVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAukletBurrowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBLVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAukletBurrowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBLVBees(on root: SCNNode) {
        if root.childNode(withName: "htBLVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAukletBurrowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLVDew(on root: SCNNode) {
        if root.childNode(withName: "htBLVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAukletBurrowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBLVGrass(on root: SCNNode) {
        if root.childNode(withName: "htBLVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAukletBurrowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBLVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBLVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAukletBurrowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBLVStone(on root: SCNNode) {
        if root.childNode(withName: "htBLVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAukletBurrowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBLVSoil(on root: SCNNode) {
        if root.childNode(withName: "htBLVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAukletBurrowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLVCloth(on root: SCNNode) {
        if root.childNode(withName: "htBLVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAukletBurrowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLVBase(on root: SCNNode) {
        if root.childNode(withName: "htBLVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAukletBurrowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBLVShadow(on root: SCNNode) {
        if root.childNode(withName: "htBLVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBLVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAukletBurrowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAukletBurrowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
