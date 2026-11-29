import SceneKit
import UIKit

/// Soft HT SoftSpoolSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKAZBlooms(on: root)
        addKAZStems(on: root)
        addKAZLeaves(on: root)
        addKAZBees(on: root)
        addKAZDew(on: root)
        addKAZGrass(on: root)
        addKAZButterfly(on: root)
        addKAZStone(on: root)
        addKAZSoil(on: root)
        addKAZCloth(on: root)
        addKAZBase(on: root)
        addKAZShadow(on: root)
        polishSoftSpoolSilverBarnMossCrestMaterials(on: root)
    }

    private static func addKAZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKAZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAZStems(on root: SCNNode) {
        if root.childNode(withName: "htKAZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKAZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKAZBees(on root: SCNNode) {
        if root.childNode(withName: "htKAZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAZDew(on root: SCNNode) {
        if root.childNode(withName: "htKAZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKAZGrass(on root: SCNNode) {
        if root.childNode(withName: "htKAZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKAZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKAZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKAZStone(on root: SCNNode) {
        if root.childNode(withName: "htKAZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKAZSoil(on root: SCNNode) {
        if root.childNode(withName: "htKAZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpoolSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAZCloth(on root: SCNNode) {
        if root.childNode(withName: "htKAZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpoolSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAZBase(on root: SCNNode) {
        if root.childNode(withName: "htKAZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpoolSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKAZShadow(on root: SCNNode) {
        if root.childNode(withName: "htKAZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKAZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpoolSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
