import SceneKit
import UIKit

/// Soft HT SoftMilletCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMilletCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMimBlooms(on: root)
        addMimStems(on: root)
        addMimLeaves(on: root)
        addMimBees(on: root)
        addMimDew(on: root)
        addMimGrass(on: root)
        addMimButterfly(on: root)
        addMimStone(on: root)
        addMimSoil(on: root)
        addMimCloth(on: root)
        addMimBase(on: root)
        addMimShadow(on: root)
        polishSoftMilletCrestMaterials(on: root)
    }

    private static func addMimBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMimBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMimBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMilletCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMimStems(on root: SCNNode) {
        if root.childNode(withName: "htMimStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMimStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMilletCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMimLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMimLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMimLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMilletCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMimBees(on root: SCNNode) {
        if root.childNode(withName: "htMimBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMimBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMilletCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMimDew(on root: SCNNode) {
        if root.childNode(withName: "htMimDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMimDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMilletCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMimGrass(on root: SCNNode) {
        if root.childNode(withName: "htMimGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMimGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMilletCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMimButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMimButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMimButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMilletCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMimStone(on root: SCNNode) {
        if root.childNode(withName: "htMimStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMimStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMilletCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMimSoil(on root: SCNNode) {
        if root.childNode(withName: "htMimSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMimSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMilletCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMimCloth(on root: SCNNode) {
        if root.childNode(withName: "htMimCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMimCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMilletCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMimBase(on root: SCNNode) {
        if root.childNode(withName: "htMimBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMimBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMilletCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMimShadow(on root: SCNNode) {
        if root.childNode(withName: "htMimShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMimShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMilletCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMilletCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
