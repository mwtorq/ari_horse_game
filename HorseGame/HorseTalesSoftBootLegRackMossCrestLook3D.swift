import SceneKit
import UIKit

/// Soft HT SoftBootLegRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTHBlooms(on: root)
        addHTHStems(on: root)
        addHTHLeaves(on: root)
        addHTHBees(on: root)
        addHTHDew(on: root)
        addHTHGrass(on: root)
        addHTHButterfly(on: root)
        addHTHStone(on: root)
        addHTHSoil(on: root)
        addHTHCloth(on: root)
        addHTHBase(on: root)
        addHTHShadow(on: root)
        polishSoftBootLegRackMossCrestMaterials(on: root)
    }

    private static func addHTHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTHBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTHStems(on root: SCNNode) {
        if root.childNode(withName: "htHTHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTHStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTHLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTHBees(on root: SCNNode) {
        if root.childNode(withName: "htHTHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTHBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTHDew(on root: SCNNode) {
        if root.childNode(withName: "htHTHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTHDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTHGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTHGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTHButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTHStone(on root: SCNNode) {
        if root.childNode(withName: "htHTHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTHStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTHSoil(on root: SCNNode) {
        if root.childNode(withName: "htHTHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTHSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootLegRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTHCloth(on root: SCNNode) {
        if root.childNode(withName: "htHTHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTHCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootLegRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTHBase(on root: SCNNode) {
        if root.childNode(withName: "htHTHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTHBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootLegRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTHShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTHShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBootLegRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
