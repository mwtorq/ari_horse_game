import SceneKit
import UIKit

/// Soft HT SoftQuiltPadShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuiltPadShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFZZBlooms(on: root)
        addFZZStems(on: root)
        addFZZLeaves(on: root)
        addFZZBees(on: root)
        addFZZDew(on: root)
        addFZZGrass(on: root)
        addFZZButterfly(on: root)
        addFZZStone(on: root)
        addFZZSoil(on: root)
        addFZZCloth(on: root)
        addFZZBase(on: root)
        addFZZShadow(on: root)
        polishSoftQuiltPadShowMossCrestMaterials(on: root)
    }

    private static func addFZZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFZZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuiltPadShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZZStems(on root: SCNNode) {
        if root.childNode(withName: "htFZZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuiltPadShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFZZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuiltPadShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFZZBees(on root: SCNNode) {
        if root.childNode(withName: "htFZZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuiltPadShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZZDew(on root: SCNNode) {
        if root.childNode(withName: "htFZZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuiltPadShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFZZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFZZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuiltPadShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFZZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFZZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuiltPadShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZZStone(on root: SCNNode) {
        if root.childNode(withName: "htFZZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuiltPadShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFZZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softQuiltPadShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFZZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softQuiltPadShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZZBase(on root: SCNNode) {
        if root.childNode(withName: "htFZZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softQuiltPadShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFZZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softQuiltPadShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuiltPadShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
