import SceneKit
import UIKit

/// Soft HT SoftPushLockHoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPushLockHoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENVBlooms(on: root)
        addENVStems(on: root)
        addENVLeaves(on: root)
        addENVBees(on: root)
        addENVDew(on: root)
        addENVGrass(on: root)
        addENVButterfly(on: root)
        addENVStone(on: root)
        addENVSoil(on: root)
        addENVCloth(on: root)
        addENVBase(on: root)
        addENVShadow(on: root)
        polishSoftPushLockHoseMossCrestMaterials(on: root)
    }

    private static func addENVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPushLockHoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENVStems(on root: SCNNode) {
        if root.childNode(withName: "htENVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPushLockHoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htENVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPushLockHoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENVBees(on root: SCNNode) {
        if root.childNode(withName: "htENVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPushLockHoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENVDew(on root: SCNNode) {
        if root.childNode(withName: "htENVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPushLockHoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENVGrass(on root: SCNNode) {
        if root.childNode(withName: "htENVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPushLockHoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPushLockHoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENVStone(on root: SCNNode) {
        if root.childNode(withName: "htENVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPushLockHoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENVSoil(on root: SCNNode) {
        if root.childNode(withName: "htENVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPushLockHoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENVCloth(on root: SCNNode) {
        if root.childNode(withName: "htENVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPushLockHoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENVBase(on root: SCNNode) {
        if root.childNode(withName: "htENVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPushLockHoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENVShadow(on root: SCNNode) {
        if root.childNode(withName: "htENVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPushLockHoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPushLockHoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
