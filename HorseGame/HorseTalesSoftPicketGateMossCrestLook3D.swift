import SceneKit
import UIKit

/// Soft HT SoftPicketGateMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPicketGateMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAPVBlooms(on: root)
        addAPVStems(on: root)
        addAPVLeaves(on: root)
        addAPVBees(on: root)
        addAPVDew(on: root)
        addAPVGrass(on: root)
        addAPVButterfly(on: root)
        addAPVStone(on: root)
        addAPVSoil(on: root)
        addAPVCloth(on: root)
        addAPVBase(on: root)
        addAPVShadow(on: root)
        polishSoftPicketGateMossCrestMaterials(on: root)
    }

    private static func addAPVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAPVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPicketGateMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPVStems(on root: SCNNode) {
        if root.childNode(withName: "htAPVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPicketGateMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAPVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPicketGateMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAPVBees(on root: SCNNode) {
        if root.childNode(withName: "htAPVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPicketGateMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPVDew(on root: SCNNode) {
        if root.childNode(withName: "htAPVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPicketGateMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAPVGrass(on root: SCNNode) {
        if root.childNode(withName: "htAPVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPicketGateMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAPVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAPVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPicketGateMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAPVStone(on root: SCNNode) {
        if root.childNode(withName: "htAPVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPicketGateMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAPVSoil(on root: SCNNode) {
        if root.childNode(withName: "htAPVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPicketGateMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPVCloth(on root: SCNNode) {
        if root.childNode(withName: "htAPVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPicketGateMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPVBase(on root: SCNNode) {
        if root.childNode(withName: "htAPVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPicketGateMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAPVShadow(on root: SCNNode) {
        if root.childNode(withName: "htAPVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAPVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPicketGateMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPicketGateMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
