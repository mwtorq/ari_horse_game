import SceneKit
import UIKit

/// Soft HT SoftQuarterLineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuarterLineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZXBlooms(on: root)
        addAZXStems(on: root)
        addAZXLeaves(on: root)
        addAZXBees(on: root)
        addAZXDew(on: root)
        addAZXGrass(on: root)
        addAZXButterfly(on: root)
        addAZXStone(on: root)
        addAZXSoil(on: root)
        addAZXCloth(on: root)
        addAZXBase(on: root)
        addAZXShadow(on: root)
        polishSoftQuarterLineMossCrestMaterials(on: root)
    }

    private static func addAZXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZXBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuarterLineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZXStems(on root: SCNNode) {
        if root.childNode(withName: "htAZXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZXStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuarterLineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZXLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuarterLineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZXBees(on root: SCNNode) {
        if root.childNode(withName: "htAZXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZXBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuarterLineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZXDew(on root: SCNNode) {
        if root.childNode(withName: "htAZXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZXDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuarterLineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZXGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZXGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuarterLineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZXButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuarterLineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZXStone(on root: SCNNode) {
        if root.childNode(withName: "htAZXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZXStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuarterLineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZXSoil(on root: SCNNode) {
        if root.childNode(withName: "htAZXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZXSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softQuarterLineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZXCloth(on root: SCNNode) {
        if root.childNode(withName: "htAZXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZXCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softQuarterLineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZXBase(on root: SCNNode) {
        if root.childNode(withName: "htAZXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZXBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softQuarterLineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZXShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZXShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softQuarterLineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuarterLineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
