import SceneKit
import UIKit

/// Soft HT SoftQuarterMarkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuarterMarkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSbfBlooms(on: root)
        addSbfStems(on: root)
        addSbfLeaves(on: root)
        addSbfBees(on: root)
        addSbfDew(on: root)
        addSbfGrass(on: root)
        addSbfButterfly(on: root)
        addSbfStone(on: root)
        addSbfSoil(on: root)
        addSbfCloth(on: root)
        addSbfBase(on: root)
        addSbfShadow(on: root)
        polishSoftQuarterMarkMossCrestMaterials(on: root)
    }

    private static func addSbfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSbfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbfBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuarterMarkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbfStems(on root: SCNNode) {
        if root.childNode(withName: "htSbfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbfStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuarterMarkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSbfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbfLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuarterMarkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSbfBees(on root: SCNNode) {
        if root.childNode(withName: "htSbfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbfBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuarterMarkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbfDew(on root: SCNNode) {
        if root.childNode(withName: "htSbfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbfDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuarterMarkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSbfGrass(on root: SCNNode) {
        if root.childNode(withName: "htSbfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbfGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuarterMarkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSbfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSbfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbfButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuarterMarkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSbfStone(on root: SCNNode) {
        if root.childNode(withName: "htSbfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbfStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuarterMarkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSbfSoil(on root: SCNNode) {
        if root.childNode(withName: "htSbfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbfSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softQuarterMarkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbfCloth(on root: SCNNode) {
        if root.childNode(withName: "htSbfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbfCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softQuarterMarkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbfBase(on root: SCNNode) {
        if root.childNode(withName: "htSbfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbfBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softQuarterMarkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSbfShadow(on root: SCNNode) {
        if root.childNode(withName: "htSbfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSbfShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softQuarterMarkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuarterMarkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
