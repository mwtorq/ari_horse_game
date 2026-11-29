import SceneKit
import UIKit

/// Soft HT SoftPequinCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPequinCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPeqBlooms(on: root)
        addPeqStems(on: root)
        addPeqLeaves(on: root)
        addPeqBees(on: root)
        addPeqDew(on: root)
        addPeqGrass(on: root)
        addPeqButterfly(on: root)
        addPeqStone(on: root)
        addPeqSoil(on: root)
        addPeqCloth(on: root)
        addPeqBase(on: root)
        addPeqShadow(on: root)
        polishSoftPequinCrestMaterials(on: root)
    }

    private static func addPeqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPeqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeqBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPequinCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPeqStems(on root: SCNNode) {
        if root.childNode(withName: "htPeqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeqStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPequinCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPeqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPeqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeqLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPequinCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPeqBees(on root: SCNNode) {
        if root.childNode(withName: "htPeqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeqBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPequinCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPeqDew(on root: SCNNode) {
        if root.childNode(withName: "htPeqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeqDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPequinCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPeqGrass(on root: SCNNode) {
        if root.childNode(withName: "htPeqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeqGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPequinCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPeqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPeqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeqButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPequinCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPeqStone(on root: SCNNode) {
        if root.childNode(withName: "htPeqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeqStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPequinCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPeqSoil(on root: SCNNode) {
        if root.childNode(withName: "htPeqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeqSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPequinCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPeqCloth(on root: SCNNode) {
        if root.childNode(withName: "htPeqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeqCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPequinCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPeqBase(on root: SCNNode) {
        if root.childNode(withName: "htPeqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeqBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPequinCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPeqShadow(on root: SCNNode) {
        if root.childNode(withName: "htPeqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeqShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPequinCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPequinCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
