import SceneKit
import UIKit

/// Soft HT SoftPryBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPryBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDAXBlooms(on: root)
        addDAXStems(on: root)
        addDAXLeaves(on: root)
        addDAXBees(on: root)
        addDAXDew(on: root)
        addDAXGrass(on: root)
        addDAXButterfly(on: root)
        addDAXStone(on: root)
        addDAXSoil(on: root)
        addDAXCloth(on: root)
        addDAXBase(on: root)
        addDAXShadow(on: root)
        polishSoftPryBarMossCrestMaterials(on: root)
    }

    private static func addDAXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDAXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPryBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAXStems(on root: SCNNode) {
        if root.childNode(withName: "htDAXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPryBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDAXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPryBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDAXBees(on root: SCNNode) {
        if root.childNode(withName: "htDAXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPryBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAXDew(on root: SCNNode) {
        if root.childNode(withName: "htDAXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPryBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDAXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDAXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPryBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDAXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDAXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPryBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAXStone(on root: SCNNode) {
        if root.childNode(withName: "htDAXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPryBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDAXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPryBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDAXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPryBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAXBase(on root: SCNNode) {
        if root.childNode(withName: "htDAXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPryBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDAXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPryBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPryBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
