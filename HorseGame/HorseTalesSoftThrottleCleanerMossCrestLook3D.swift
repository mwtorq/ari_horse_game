import SceneKit
import UIKit

/// Soft HT SoftThrottleCleanerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThrottleCleanerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDZBlooms(on: root)
        addEDZStems(on: root)
        addEDZLeaves(on: root)
        addEDZBees(on: root)
        addEDZDew(on: root)
        addEDZGrass(on: root)
        addEDZButterfly(on: root)
        addEDZStone(on: root)
        addEDZSoil(on: root)
        addEDZCloth(on: root)
        addEDZBase(on: root)
        addEDZShadow(on: root)
        polishSoftThrottleCleanerMossCrestMaterials(on: root)
    }

    private static func addEDZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDZBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softThrottleCleanerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDZStems(on root: SCNNode) {
        if root.childNode(withName: "htEDZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDZStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softThrottleCleanerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDZLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softThrottleCleanerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDZBees(on root: SCNNode) {
        if root.childNode(withName: "htEDZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDZBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softThrottleCleanerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDZDew(on root: SCNNode) {
        if root.childNode(withName: "htEDZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDZDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softThrottleCleanerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDZGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDZGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softThrottleCleanerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDZButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softThrottleCleanerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDZStone(on root: SCNNode) {
        if root.childNode(withName: "htEDZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDZStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softThrottleCleanerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDZSoil(on root: SCNNode) {
        if root.childNode(withName: "htEDZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDZSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThrottleCleanerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDZCloth(on root: SCNNode) {
        if root.childNode(withName: "htEDZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDZCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThrottleCleanerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDZBase(on root: SCNNode) {
        if root.childNode(withName: "htEDZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDZBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThrottleCleanerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDZShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDZShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThrottleCleanerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThrottleCleanerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
