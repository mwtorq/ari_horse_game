import SceneKit
import UIKit

/// Soft HT SoftMirrorCleatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMirrorCleatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEACBlooms(on: root)
        addEACStems(on: root)
        addEACLeaves(on: root)
        addEACBees(on: root)
        addEACDew(on: root)
        addEACGrass(on: root)
        addEACButterfly(on: root)
        addEACStone(on: root)
        addEACSoil(on: root)
        addEACCloth(on: root)
        addEACBase(on: root)
        addEACShadow(on: root)
        polishSoftMirrorCleatMossCrestMaterials(on: root)
    }

    private static func addEACBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEACBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEACBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMirrorCleatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEACStems(on root: SCNNode) {
        if root.childNode(withName: "htEACStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEACStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMirrorCleatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEACLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEACLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEACLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMirrorCleatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEACBees(on root: SCNNode) {
        if root.childNode(withName: "htEACBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEACBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMirrorCleatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEACDew(on root: SCNNode) {
        if root.childNode(withName: "htEACDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEACDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMirrorCleatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEACGrass(on root: SCNNode) {
        if root.childNode(withName: "htEACGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEACGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMirrorCleatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEACButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEACButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEACButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMirrorCleatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEACStone(on root: SCNNode) {
        if root.childNode(withName: "htEACStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEACStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMirrorCleatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEACSoil(on root: SCNNode) {
        if root.childNode(withName: "htEACSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEACSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMirrorCleatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEACCloth(on root: SCNNode) {
        if root.childNode(withName: "htEACCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEACCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMirrorCleatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEACBase(on root: SCNNode) {
        if root.childNode(withName: "htEACBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEACBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMirrorCleatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEACShadow(on root: SCNNode) {
        if root.childNode(withName: "htEACShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEACShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMirrorCleatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMirrorCleatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
