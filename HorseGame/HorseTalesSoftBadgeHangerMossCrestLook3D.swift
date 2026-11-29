import SceneKit
import UIKit

/// Soft HT SoftBadgeHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMXBlooms(on: root)
        addJMXStems(on: root)
        addJMXLeaves(on: root)
        addJMXBees(on: root)
        addJMXDew(on: root)
        addJMXGrass(on: root)
        addJMXButterfly(on: root)
        addJMXStone(on: root)
        addJMXSoil(on: root)
        addJMXCloth(on: root)
        addJMXBase(on: root)
        addJMXShadow(on: root)
        polishSoftBadgeHangerMossCrestMaterials(on: root)
    }

    private static func addJMXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMXStems(on root: SCNNode) {
        if root.childNode(withName: "htJMXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMXBees(on root: SCNNode) {
        if root.childNode(withName: "htJMXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMXDew(on root: SCNNode) {
        if root.childNode(withName: "htJMXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMXStone(on root: SCNNode) {
        if root.childNode(withName: "htJMXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJMXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBadgeHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJMXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBadgeHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMXBase(on root: SCNNode) {
        if root.childNode(withName: "htJMXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBadgeHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBadgeHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
