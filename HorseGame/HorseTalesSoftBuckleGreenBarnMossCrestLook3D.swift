import SceneKit
import UIKit

/// Soft HT SoftBuckleGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKORBlooms(on: root)
        addKORStems(on: root)
        addKORLeaves(on: root)
        addKORBees(on: root)
        addKORDew(on: root)
        addKORGrass(on: root)
        addKORButterfly(on: root)
        addKORStone(on: root)
        addKORSoil(on: root)
        addKORCloth(on: root)
        addKORBase(on: root)
        addKORShadow(on: root)
        polishSoftBuckleGreenBarnMossCrestMaterials(on: root)
    }

    private static func addKORBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKORBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKORBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKORStems(on root: SCNNode) {
        if root.childNode(withName: "htKORStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKORStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKORLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKORLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKORLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKORBees(on root: SCNNode) {
        if root.childNode(withName: "htKORBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKORBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKORDew(on root: SCNNode) {
        if root.childNode(withName: "htKORDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKORDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKORGrass(on root: SCNNode) {
        if root.childNode(withName: "htKORGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKORGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKORButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKORButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKORButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKORStone(on root: SCNNode) {
        if root.childNode(withName: "htKORStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKORStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKORSoil(on root: SCNNode) {
        if root.childNode(withName: "htKORSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKORSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBuckleGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKORCloth(on root: SCNNode) {
        if root.childNode(withName: "htKORCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKORCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBuckleGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKORBase(on root: SCNNode) {
        if root.childNode(withName: "htKORBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKORBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBuckleGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKORShadow(on root: SCNNode) {
        if root.childNode(withName: "htKORShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKORShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBuckleGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
