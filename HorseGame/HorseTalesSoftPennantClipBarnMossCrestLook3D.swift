import SceneKit
import UIKit

/// Soft HT SoftPennantClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVZBlooms(on: root)
        addIVZStems(on: root)
        addIVZLeaves(on: root)
        addIVZBees(on: root)
        addIVZDew(on: root)
        addIVZGrass(on: root)
        addIVZButterfly(on: root)
        addIVZStone(on: root)
        addIVZSoil(on: root)
        addIVZCloth(on: root)
        addIVZBase(on: root)
        addIVZShadow(on: root)
        polishSoftPennantClipBarnMossCrestMaterials(on: root)
    }

    private static func addIVZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVZStems(on root: SCNNode) {
        if root.childNode(withName: "htIVZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVZBees(on root: SCNNode) {
        if root.childNode(withName: "htIVZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVZDew(on root: SCNNode) {
        if root.childNode(withName: "htIVZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVZGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVZStone(on root: SCNNode) {
        if root.childNode(withName: "htIVZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVZSoil(on root: SCNNode) {
        if root.childNode(withName: "htIVZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPennantClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVZCloth(on root: SCNNode) {
        if root.childNode(withName: "htIVZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPennantClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVZBase(on root: SCNNode) {
        if root.childNode(withName: "htIVZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPennantClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVZShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softPennantClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
