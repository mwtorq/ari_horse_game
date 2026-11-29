import SceneKit
import UIKit

/// Soft HT PrairieDock accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesPrairieDockLook3D {

    static func applyAll(on root: SCNNode) {
        addPdkBlooms(on: root)
        addPdkStems(on: root)
        addPdkLeaves(on: root)
        addPdkBees(on: root)
        addPdkDew(on: root)
        addPdkGrass(on: root)
        addPdkButterfly(on: root)
        addPdkStone(on: root)
        addPdkSoil(on: root)
        addPdkCloth(on: root)
        addPdkBase(on: root)
        addPdkShadow(on: root)
        polishPrairieDockMaterials(on: root)
    }

    private static func addPdkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPdkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdkBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.prairieDockBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.28, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPdkStems(on root: SCNNode) {
        if root.childNode(withName: "htPdkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdkStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.prairieDockStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.14, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPdkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPdkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdkLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.prairieDockLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.31, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPdkBees(on root: SCNNode) {
        if root.childNode(withName: "htPdkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdkBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.prairieDockBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.38, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPdkDew(on root: SCNNode) {
        if root.childNode(withName: "htPdkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdkDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.prairieDockDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.15, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPdkGrass(on root: SCNNode) {
        if root.childNode(withName: "htPdkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdkGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.prairieDockGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.3, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPdkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPdkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdkButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.prairieDockButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.44, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPdkStone(on root: SCNNode) {
        if root.childNode(withName: "htPdkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdkStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.prairieDockStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPdkSoil(on root: SCNNode) {
        if root.childNode(withName: "htPdkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdkSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.prairieDockSoil()
        so.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addPdkCloth(on root: SCNNode) {
        if root.childNode(withName: "htPdkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdkCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.prairieDockCloth()
        c.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addPdkBase(on root: SCNNode) {
        if root.childNode(withName: "htPdkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdkBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.prairieDockBase()
        b.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addPdkShadow(on root: SCNNode) {
        if root.childNode(withName: "htPdkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdkShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.prairieDockShadow()
        sh.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishPrairieDockMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
