import SceneKit
import UIKit

/// Soft HT SoftShirtCollarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtCollarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJZBlooms(on: root)
        addIJZStems(on: root)
        addIJZLeaves(on: root)
        addIJZBees(on: root)
        addIJZDew(on: root)
        addIJZGrass(on: root)
        addIJZButterfly(on: root)
        addIJZStone(on: root)
        addIJZSoil(on: root)
        addIJZCloth(on: root)
        addIJZBase(on: root)
        addIJZShadow(on: root)
        polishSoftShirtCollarMossCrestMaterials(on: root)
    }

    private static func addIJZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtCollarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJZStems(on root: SCNNode) {
        if root.childNode(withName: "htIJZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtCollarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtCollarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJZBees(on root: SCNNode) {
        if root.childNode(withName: "htIJZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtCollarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJZDew(on root: SCNNode) {
        if root.childNode(withName: "htIJZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtCollarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJZGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtCollarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtCollarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJZStone(on root: SCNNode) {
        if root.childNode(withName: "htIJZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtCollarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJZSoil(on root: SCNNode) {
        if root.childNode(withName: "htIJZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShirtCollarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJZCloth(on root: SCNNode) {
        if root.childNode(withName: "htIJZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShirtCollarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJZBase(on root: SCNNode) {
        if root.childNode(withName: "htIJZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShirtCollarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJZShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShirtCollarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtCollarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
