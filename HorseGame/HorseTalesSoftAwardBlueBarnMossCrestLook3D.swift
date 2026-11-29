import SceneKit
import UIKit

/// Soft HT SoftAwardBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIZZBlooms(on: root)
        addIZZStems(on: root)
        addIZZLeaves(on: root)
        addIZZBees(on: root)
        addIZZDew(on: root)
        addIZZGrass(on: root)
        addIZZButterfly(on: root)
        addIZZStone(on: root)
        addIZZSoil(on: root)
        addIZZCloth(on: root)
        addIZZBase(on: root)
        addIZZShadow(on: root)
        polishSoftAwardBlueBarnMossCrestMaterials(on: root)
    }

    private static func addIZZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIZZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZZStems(on root: SCNNode) {
        if root.childNode(withName: "htIZZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIZZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIZZBees(on root: SCNNode) {
        if root.childNode(withName: "htIZZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZZDew(on root: SCNNode) {
        if root.childNode(withName: "htIZZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIZZGrass(on root: SCNNode) {
        if root.childNode(withName: "htIZZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIZZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIZZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIZZStone(on root: SCNNode) {
        if root.childNode(withName: "htIZZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIZZSoil(on root: SCNNode) {
        if root.childNode(withName: "htIZZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAwardBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZZCloth(on root: SCNNode) {
        if root.childNode(withName: "htIZZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAwardBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZZBase(on root: SCNNode) {
        if root.childNode(withName: "htIZZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAwardBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIZZShadow(on root: SCNNode) {
        if root.childNode(withName: "htIZZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIZZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAwardBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
