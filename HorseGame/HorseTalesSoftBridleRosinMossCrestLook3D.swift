import SceneKit
import UIKit

/// Soft HT SoftBridleRosinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleRosinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNZBlooms(on: root)
        addHNZStems(on: root)
        addHNZLeaves(on: root)
        addHNZBees(on: root)
        addHNZDew(on: root)
        addHNZGrass(on: root)
        addHNZButterfly(on: root)
        addHNZStone(on: root)
        addHNZSoil(on: root)
        addHNZCloth(on: root)
        addHNZBase(on: root)
        addHNZShadow(on: root)
        polishSoftBridleRosinMossCrestMaterials(on: root)
    }

    private static func addHNZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleRosinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNZStems(on root: SCNNode) {
        if root.childNode(withName: "htHNZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleRosinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleRosinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNZBees(on root: SCNNode) {
        if root.childNode(withName: "htHNZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleRosinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNZDew(on root: SCNNode) {
        if root.childNode(withName: "htHNZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleRosinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNZGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleRosinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleRosinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNZStone(on root: SCNNode) {
        if root.childNode(withName: "htHNZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleRosinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNZSoil(on root: SCNNode) {
        if root.childNode(withName: "htHNZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBridleRosinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNZCloth(on root: SCNNode) {
        if root.childNode(withName: "htHNZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBridleRosinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNZBase(on root: SCNNode) {
        if root.childNode(withName: "htHNZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBridleRosinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNZShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBridleRosinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleRosinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
