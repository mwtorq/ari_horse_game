import SceneKit
import UIKit

/// Soft HT SoftPennantRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIUZBlooms(on: root)
        addIUZStems(on: root)
        addIUZLeaves(on: root)
        addIUZBees(on: root)
        addIUZDew(on: root)
        addIUZGrass(on: root)
        addIUZButterfly(on: root)
        addIUZStone(on: root)
        addIUZSoil(on: root)
        addIUZCloth(on: root)
        addIUZBase(on: root)
        addIUZShadow(on: root)
        polishSoftPennantRedBarnMossCrestMaterials(on: root)
    }

    private static func addIUZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIUZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUZStems(on root: SCNNode) {
        if root.childNode(withName: "htIUZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIUZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIUZBees(on root: SCNNode) {
        if root.childNode(withName: "htIUZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUZDew(on root: SCNNode) {
        if root.childNode(withName: "htIUZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIUZGrass(on root: SCNNode) {
        if root.childNode(withName: "htIUZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIUZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIUZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIUZStone(on root: SCNNode) {
        if root.childNode(withName: "htIUZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIUZSoil(on root: SCNNode) {
        if root.childNode(withName: "htIUZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPennantRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUZCloth(on root: SCNNode) {
        if root.childNode(withName: "htIUZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPennantRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUZBase(on root: SCNNode) {
        if root.childNode(withName: "htIUZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPennantRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIUZShadow(on root: SCNNode) {
        if root.childNode(withName: "htIUZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIUZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPennantRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
