import SceneKit
import UIKit

/// Soft HT SoftAgateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAgateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUbqBlooms(on: root)
        addUbqStems(on: root)
        addUbqLeaves(on: root)
        addUbqBees(on: root)
        addUbqDew(on: root)
        addUbqGrass(on: root)
        addUbqButterfly(on: root)
        addUbqStone(on: root)
        addUbqSoil(on: root)
        addUbqCloth(on: root)
        addUbqBase(on: root)
        addUbqShadow(on: root)
        polishSoftAgateMossCrestMaterials(on: root)
    }

    private static func addUbqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUbqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbqBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAgateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUbqStems(on root: SCNNode) {
        if root.childNode(withName: "htUbqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbqStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAgateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUbqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUbqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbqLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAgateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUbqBees(on root: SCNNode) {
        if root.childNode(withName: "htUbqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbqBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAgateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUbqDew(on root: SCNNode) {
        if root.childNode(withName: "htUbqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbqDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAgateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUbqGrass(on root: SCNNode) {
        if root.childNode(withName: "htUbqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbqGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAgateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUbqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUbqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbqButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAgateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUbqStone(on root: SCNNode) {
        if root.childNode(withName: "htUbqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbqStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAgateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUbqSoil(on root: SCNNode) {
        if root.childNode(withName: "htUbqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbqSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAgateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUbqCloth(on root: SCNNode) {
        if root.childNode(withName: "htUbqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbqCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAgateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUbqBase(on root: SCNNode) {
        if root.childNode(withName: "htUbqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbqBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAgateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUbqShadow(on root: SCNNode) {
        if root.childNode(withName: "htUbqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUbqShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAgateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAgateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
