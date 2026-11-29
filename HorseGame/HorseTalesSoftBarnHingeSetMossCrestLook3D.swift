import SceneKit
import UIKit

/// Soft HT SoftBarnHingeSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnHingeSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGOMBlooms(on: root)
        addGOMStems(on: root)
        addGOMLeaves(on: root)
        addGOMBees(on: root)
        addGOMDew(on: root)
        addGOMGrass(on: root)
        addGOMButterfly(on: root)
        addGOMStone(on: root)
        addGOMSoil(on: root)
        addGOMCloth(on: root)
        addGOMBase(on: root)
        addGOMShadow(on: root)
        polishSoftBarnHingeSetMossCrestMaterials(on: root)
    }

    private static func addGOMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGOMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnHingeSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOMStems(on root: SCNNode) {
        if root.childNode(withName: "htGOMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnHingeSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGOMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnHingeSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGOMBees(on root: SCNNode) {
        if root.childNode(withName: "htGOMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnHingeSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOMDew(on root: SCNNode) {
        if root.childNode(withName: "htGOMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnHingeSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGOMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGOMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnHingeSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGOMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGOMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnHingeSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOMStone(on root: SCNNode) {
        if root.childNode(withName: "htGOMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnHingeSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGOMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnHingeSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGOMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnHingeSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOMBase(on root: SCNNode) {
        if root.childNode(withName: "htGOMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnHingeSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGOMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnHingeSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnHingeSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
