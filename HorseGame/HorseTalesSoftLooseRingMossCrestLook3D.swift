import SceneKit
import UIKit

/// Soft HT SoftLooseRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLooseRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWXBlooms(on: root)
        addAWXStems(on: root)
        addAWXLeaves(on: root)
        addAWXBees(on: root)
        addAWXDew(on: root)
        addAWXGrass(on: root)
        addAWXButterfly(on: root)
        addAWXStone(on: root)
        addAWXSoil(on: root)
        addAWXCloth(on: root)
        addAWXBase(on: root)
        addAWXShadow(on: root)
        polishSoftLooseRingMossCrestMaterials(on: root)
    }

    private static func addAWXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLooseRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWXStems(on root: SCNNode) {
        if root.childNode(withName: "htAWXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLooseRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLooseRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWXBees(on root: SCNNode) {
        if root.childNode(withName: "htAWXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLooseRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWXDew(on root: SCNNode) {
        if root.childNode(withName: "htAWXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLooseRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWXGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLooseRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLooseRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWXStone(on root: SCNNode) {
        if root.childNode(withName: "htAWXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLooseRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWXSoil(on root: SCNNode) {
        if root.childNode(withName: "htAWXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLooseRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWXCloth(on root: SCNNode) {
        if root.childNode(withName: "htAWXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLooseRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWXBase(on root: SCNNode) {
        if root.childNode(withName: "htAWXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLooseRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWXShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLooseRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLooseRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
