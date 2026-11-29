import SceneKit
import UIKit

/// Soft HT SoftCassiaSennaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCassiaSennaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAAXBlooms(on: root)
        addAAXStems(on: root)
        addAAXLeaves(on: root)
        addAAXBees(on: root)
        addAAXDew(on: root)
        addAAXGrass(on: root)
        addAAXButterfly(on: root)
        addAAXStone(on: root)
        addAAXSoil(on: root)
        addAAXCloth(on: root)
        addAAXBase(on: root)
        addAAXShadow(on: root)
        polishSoftCassiaSennaMossCrestMaterials(on: root)
    }

    private static func addAAXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAAXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCassiaSennaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAXStems(on root: SCNNode) {
        if root.childNode(withName: "htAAXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCassiaSennaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAAXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCassiaSennaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAAXBees(on root: SCNNode) {
        if root.childNode(withName: "htAAXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCassiaSennaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAXDew(on root: SCNNode) {
        if root.childNode(withName: "htAAXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCassiaSennaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAAXGrass(on root: SCNNode) {
        if root.childNode(withName: "htAAXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCassiaSennaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAAXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAAXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCassiaSennaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAAXStone(on root: SCNNode) {
        if root.childNode(withName: "htAAXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCassiaSennaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAAXSoil(on root: SCNNode) {
        if root.childNode(withName: "htAAXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCassiaSennaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAXCloth(on root: SCNNode) {
        if root.childNode(withName: "htAAXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCassiaSennaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAXBase(on root: SCNNode) {
        if root.childNode(withName: "htAAXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCassiaSennaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAAXShadow(on root: SCNNode) {
        if root.childNode(withName: "htAAXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAAXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCassiaSennaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCassiaSennaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
