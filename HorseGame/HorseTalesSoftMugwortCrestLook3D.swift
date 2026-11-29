import SceneKit
import UIKit

/// Soft HT SoftMugwortCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMugwortCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMugBlooms(on: root)
        addMugStems(on: root)
        addMugLeaves(on: root)
        addMugBees(on: root)
        addMugDew(on: root)
        addMugGrass(on: root)
        addMugButterfly(on: root)
        addMugStone(on: root)
        addMugSoil(on: root)
        addMugCloth(on: root)
        addMugBase(on: root)
        addMugShadow(on: root)
        polishSoftMugwortCrestMaterials(on: root)
    }

    private static func addMugBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMugBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMugBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMugwortCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMugStems(on root: SCNNode) {
        if root.childNode(withName: "htMugStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMugStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMugwortCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMugLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMugLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMugLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMugwortCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMugBees(on root: SCNNode) {
        if root.childNode(withName: "htMugBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMugBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMugwortCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMugDew(on root: SCNNode) {
        if root.childNode(withName: "htMugDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMugDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMugwortCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMugGrass(on root: SCNNode) {
        if root.childNode(withName: "htMugGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMugGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMugwortCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMugButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMugButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMugButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMugwortCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMugStone(on root: SCNNode) {
        if root.childNode(withName: "htMugStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMugStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMugwortCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMugSoil(on root: SCNNode) {
        if root.childNode(withName: "htMugSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMugSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMugwortCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMugCloth(on root: SCNNode) {
        if root.childNode(withName: "htMugCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMugCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMugwortCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMugBase(on root: SCNNode) {
        if root.childNode(withName: "htMugBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMugBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMugwortCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMugShadow(on root: SCNNode) {
        if root.childNode(withName: "htMugShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMugShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMugwortCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMugwortCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
