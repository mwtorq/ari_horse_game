import SceneKit
import UIKit

/// Soft HT SoftSeepageMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeepageMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKimBlooms(on: root)
        addKimStems(on: root)
        addKimLeaves(on: root)
        addKimBees(on: root)
        addKimDew(on: root)
        addKimGrass(on: root)
        addKimButterfly(on: root)
        addKimStone(on: root)
        addKimSoil(on: root)
        addKimCloth(on: root)
        addKimBase(on: root)
        addKimShadow(on: root)
        polishSoftSeepageMossCrestMaterials(on: root)
    }

    private static func addKimBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKimBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKimBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeepageMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKimStems(on root: SCNNode) {
        if root.childNode(withName: "htKimStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKimStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeepageMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKimLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKimLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKimLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeepageMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKimBees(on root: SCNNode) {
        if root.childNode(withName: "htKimBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKimBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeepageMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKimDew(on root: SCNNode) {
        if root.childNode(withName: "htKimDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKimDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeepageMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKimGrass(on root: SCNNode) {
        if root.childNode(withName: "htKimGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKimGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeepageMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKimButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKimButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKimButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeepageMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKimStone(on root: SCNNode) {
        if root.childNode(withName: "htKimStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKimStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeepageMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKimSoil(on root: SCNNode) {
        if root.childNode(withName: "htKimSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKimSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeepageMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKimCloth(on root: SCNNode) {
        if root.childNode(withName: "htKimCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKimCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeepageMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKimBase(on root: SCNNode) {
        if root.childNode(withName: "htKimBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKimBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeepageMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKimShadow(on root: SCNNode) {
        if root.childNode(withName: "htKimShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKimShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeepageMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeepageMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
