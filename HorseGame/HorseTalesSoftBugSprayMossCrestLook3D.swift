import SceneKit
import UIKit

/// Soft HT SoftBugSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBugSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHifBlooms(on: root)
        addHifStems(on: root)
        addHifLeaves(on: root)
        addHifBees(on: root)
        addHifDew(on: root)
        addHifGrass(on: root)
        addHifButterfly(on: root)
        addHifStone(on: root)
        addHifSoil(on: root)
        addHifCloth(on: root)
        addHifBase(on: root)
        addHifShadow(on: root)
        polishSoftBugSprayMossCrestMaterials(on: root)
    }

    private static func addHifBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHifBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHifBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBugSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHifStems(on root: SCNNode) {
        if root.childNode(withName: "htHifStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHifStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBugSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHifLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHifLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHifLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBugSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHifBees(on root: SCNNode) {
        if root.childNode(withName: "htHifBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHifBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBugSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHifDew(on root: SCNNode) {
        if root.childNode(withName: "htHifDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHifDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBugSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHifGrass(on root: SCNNode) {
        if root.childNode(withName: "htHifGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHifGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBugSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHifButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHifButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHifButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBugSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHifStone(on root: SCNNode) {
        if root.childNode(withName: "htHifStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHifStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBugSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHifSoil(on root: SCNNode) {
        if root.childNode(withName: "htHifSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHifSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBugSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHifCloth(on root: SCNNode) {
        if root.childNode(withName: "htHifCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHifCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBugSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHifBase(on root: SCNNode) {
        if root.childNode(withName: "htHifBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHifBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBugSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHifShadow(on root: SCNNode) {
        if root.childNode(withName: "htHifShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHifShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBugSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBugSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
