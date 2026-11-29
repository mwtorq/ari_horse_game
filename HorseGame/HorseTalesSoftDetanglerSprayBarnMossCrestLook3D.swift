import SceneKit
import UIKit

/// Soft HT SoftDetanglerSprayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDetanglerSprayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFZBlooms(on: root)
        addFFZStems(on: root)
        addFFZLeaves(on: root)
        addFFZBees(on: root)
        addFFZDew(on: root)
        addFFZGrass(on: root)
        addFFZButterfly(on: root)
        addFFZStone(on: root)
        addFFZSoil(on: root)
        addFFZCloth(on: root)
        addFFZBase(on: root)
        addFFZShadow(on: root)
        polishSoftDetanglerSprayBarnMossCrestMaterials(on: root)
    }

    private static func addFFZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDetanglerSprayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFZStems(on root: SCNNode) {
        if root.childNode(withName: "htFFZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDetanglerSprayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDetanglerSprayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFZBees(on root: SCNNode) {
        if root.childNode(withName: "htFFZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDetanglerSprayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFZDew(on root: SCNNode) {
        if root.childNode(withName: "htFFZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDetanglerSprayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDetanglerSprayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDetanglerSprayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFZStone(on root: SCNNode) {
        if root.childNode(withName: "htFFZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDetanglerSprayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFFZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDetanglerSprayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFFZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDetanglerSprayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFZBase(on root: SCNNode) {
        if root.childNode(withName: "htFFZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDetanglerSprayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDetanglerSprayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDetanglerSprayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
