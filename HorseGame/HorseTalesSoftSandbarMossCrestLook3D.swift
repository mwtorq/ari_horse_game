import SceneKit
import UIKit

/// Soft HT SoftSandbarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSandbarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCimBlooms(on: root)
        addCimStems(on: root)
        addCimLeaves(on: root)
        addCimBees(on: root)
        addCimDew(on: root)
        addCimGrass(on: root)
        addCimButterfly(on: root)
        addCimStone(on: root)
        addCimSoil(on: root)
        addCimCloth(on: root)
        addCimBase(on: root)
        addCimShadow(on: root)
        polishSoftSandbarMossCrestMaterials(on: root)
    }

    private static func addCimBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCimBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCimBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSandbarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCimStems(on root: SCNNode) {
        if root.childNode(withName: "htCimStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCimStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSandbarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCimLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCimLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCimLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSandbarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCimBees(on root: SCNNode) {
        if root.childNode(withName: "htCimBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCimBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSandbarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCimDew(on root: SCNNode) {
        if root.childNode(withName: "htCimDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCimDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSandbarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCimGrass(on root: SCNNode) {
        if root.childNode(withName: "htCimGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCimGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSandbarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCimButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCimButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCimButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSandbarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCimStone(on root: SCNNode) {
        if root.childNode(withName: "htCimStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCimStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSandbarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCimSoil(on root: SCNNode) {
        if root.childNode(withName: "htCimSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCimSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandbarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCimCloth(on root: SCNNode) {
        if root.childNode(withName: "htCimCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCimCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandbarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCimBase(on root: SCNNode) {
        if root.childNode(withName: "htCimBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCimBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandbarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCimShadow(on root: SCNNode) {
        if root.childNode(withName: "htCimShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCimShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSandbarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSandbarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
