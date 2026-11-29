import SceneKit
import UIKit

/// Soft HT SoftStartBellBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStartBellBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFORBlooms(on: root)
        addFORStems(on: root)
        addFORLeaves(on: root)
        addFORBees(on: root)
        addFORDew(on: root)
        addFORGrass(on: root)
        addFORButterfly(on: root)
        addFORStone(on: root)
        addFORSoil(on: root)
        addFORCloth(on: root)
        addFORBase(on: root)
        addFORShadow(on: root)
        polishSoftStartBellBarnMossCrestMaterials(on: root)
    }

    private static func addFORBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFORBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFORBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStartBellBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFORStems(on root: SCNNode) {
        if root.childNode(withName: "htFORStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFORStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStartBellBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFORLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFORLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFORLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStartBellBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFORBees(on root: SCNNode) {
        if root.childNode(withName: "htFORBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFORBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStartBellBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFORDew(on root: SCNNode) {
        if root.childNode(withName: "htFORDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFORDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStartBellBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFORGrass(on root: SCNNode) {
        if root.childNode(withName: "htFORGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFORGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStartBellBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFORButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFORButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFORButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStartBellBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFORStone(on root: SCNNode) {
        if root.childNode(withName: "htFORStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFORStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStartBellBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFORSoil(on root: SCNNode) {
        if root.childNode(withName: "htFORSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFORSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStartBellBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFORCloth(on root: SCNNode) {
        if root.childNode(withName: "htFORCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFORCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStartBellBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFORBase(on root: SCNNode) {
        if root.childNode(withName: "htFORBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFORBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStartBellBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFORShadow(on root: SCNNode) {
        if root.childNode(withName: "htFORShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFORShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStartBellBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStartBellBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
