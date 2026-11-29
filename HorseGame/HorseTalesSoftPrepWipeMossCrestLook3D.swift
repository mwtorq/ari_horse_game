import SceneKit
import UIKit

/// Soft HT SoftPrepWipeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrepWipeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEOVBlooms(on: root)
        addEOVStems(on: root)
        addEOVLeaves(on: root)
        addEOVBees(on: root)
        addEOVDew(on: root)
        addEOVGrass(on: root)
        addEOVButterfly(on: root)
        addEOVStone(on: root)
        addEOVSoil(on: root)
        addEOVCloth(on: root)
        addEOVBase(on: root)
        addEOVShadow(on: root)
        polishSoftPrepWipeMossCrestMaterials(on: root)
    }

    private static func addEOVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEOVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrepWipeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOVStems(on root: SCNNode) {
        if root.childNode(withName: "htEOVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrepWipeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEOVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrepWipeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEOVBees(on root: SCNNode) {
        if root.childNode(withName: "htEOVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrepWipeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOVDew(on root: SCNNode) {
        if root.childNode(withName: "htEOVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrepWipeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEOVGrass(on root: SCNNode) {
        if root.childNode(withName: "htEOVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrepWipeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEOVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEOVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrepWipeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOVStone(on root: SCNNode) {
        if root.childNode(withName: "htEOVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrepWipeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOVSoil(on root: SCNNode) {
        if root.childNode(withName: "htEOVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPrepWipeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOVCloth(on root: SCNNode) {
        if root.childNode(withName: "htEOVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPrepWipeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOVBase(on root: SCNNode) {
        if root.childNode(withName: "htEOVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPrepWipeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOVShadow(on root: SCNNode) {
        if root.childNode(withName: "htEOVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPrepWipeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrepWipeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
