import SceneKit
import UIKit

/// Soft HT SoftBrookstoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrookstoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAimBlooms(on: root)
        addAimStems(on: root)
        addAimLeaves(on: root)
        addAimBees(on: root)
        addAimDew(on: root)
        addAimGrass(on: root)
        addAimButterfly(on: root)
        addAimStone(on: root)
        addAimSoil(on: root)
        addAimCloth(on: root)
        addAimBase(on: root)
        addAimShadow(on: root)
        polishSoftBrookstoneMossCrestMaterials(on: root)
    }

    private static func addAimBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAimBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAimBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrookstoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAimStems(on root: SCNNode) {
        if root.childNode(withName: "htAimStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAimStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrookstoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAimLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAimLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAimLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrookstoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAimBees(on root: SCNNode) {
        if root.childNode(withName: "htAimBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAimBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrookstoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAimDew(on root: SCNNode) {
        if root.childNode(withName: "htAimDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAimDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrookstoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAimGrass(on root: SCNNode) {
        if root.childNode(withName: "htAimGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAimGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrookstoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAimButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAimButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAimButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrookstoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAimStone(on root: SCNNode) {
        if root.childNode(withName: "htAimStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAimStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrookstoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAimSoil(on root: SCNNode) {
        if root.childNode(withName: "htAimSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAimSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrookstoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAimCloth(on root: SCNNode) {
        if root.childNode(withName: "htAimCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAimCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrookstoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAimBase(on root: SCNNode) {
        if root.childNode(withName: "htAimBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAimBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrookstoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAimShadow(on root: SCNNode) {
        if root.childNode(withName: "htAimShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAimShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBrookstoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrookstoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
