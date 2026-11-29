import SceneKit
import UIKit

/// Soft HT SoftSpoolClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBZBlooms(on: root)
        addKBZStems(on: root)
        addKBZLeaves(on: root)
        addKBZBees(on: root)
        addKBZDew(on: root)
        addKBZGrass(on: root)
        addKBZButterfly(on: root)
        addKBZStone(on: root)
        addKBZSoil(on: root)
        addKBZCloth(on: root)
        addKBZBase(on: root)
        addKBZShadow(on: root)
        polishSoftSpoolClipBarnMossCrestMaterials(on: root)
    }

    private static func addKBZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBZStems(on root: SCNNode) {
        if root.childNode(withName: "htKBZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBZBees(on root: SCNNode) {
        if root.childNode(withName: "htKBZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBZDew(on root: SCNNode) {
        if root.childNode(withName: "htKBZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBZGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBZStone(on root: SCNNode) {
        if root.childNode(withName: "htKBZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBZSoil(on root: SCNNode) {
        if root.childNode(withName: "htKBZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpoolClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBZCloth(on root: SCNNode) {
        if root.childNode(withName: "htKBZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpoolClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBZBase(on root: SCNNode) {
        if root.childNode(withName: "htKBZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpoolClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBZShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSpoolClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
