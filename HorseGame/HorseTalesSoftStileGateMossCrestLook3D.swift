import SceneKit
import UIKit

/// Soft HT SoftStileGateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStileGateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPZBlooms(on: root)
        addAPZStems(on: root)
        addAPZLeaves(on: root)
        addAPZBees(on: root)
        addAPZDew(on: root)
        addAPZGrass(on: root)
        addAPZButterfly(on: root)
        addAPZStone(on: root)
        addAPZSoil(on: root)
        addAPZCloth(on: root)
        addAPZBase(on: root)
        addAPZShadow(on: root)
        polishSoftStileGateMossCrestMaterials(on: root)
    }

    private static func addAPZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStileGateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPZStems(on root: SCNNode) {
        if root.childNode(withName: "htAPZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStileGateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStileGateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPZBees(on root: SCNNode) {
        if root.childNode(withName: "htAPZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStileGateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPZDew(on root: SCNNode) {
        if root.childNode(withName: "htAPZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStileGateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPZGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStileGateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStileGateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPZStone(on root: SCNNode) {
        if root.childNode(withName: "htAPZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStileGateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPZSoil(on root: SCNNode) {
        if root.childNode(withName: "htAPZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStileGateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPZCloth(on root: SCNNode) {
        if root.childNode(withName: "htAPZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStileGateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPZBase(on root: SCNNode) {
        if root.childNode(withName: "htAPZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStileGateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPZShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStileGateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStileGateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
