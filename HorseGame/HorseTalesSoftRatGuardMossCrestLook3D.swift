import SceneKit
import UIKit

/// Soft HT SoftRatGuardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRatGuardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGJBlooms(on: root)
        addBGJStems(on: root)
        addBGJLeaves(on: root)
        addBGJBees(on: root)
        addBGJDew(on: root)
        addBGJGrass(on: root)
        addBGJButterfly(on: root)
        addBGJStone(on: root)
        addBGJSoil(on: root)
        addBGJCloth(on: root)
        addBGJBase(on: root)
        addBGJShadow(on: root)
        polishSoftRatGuardMossCrestMaterials(on: root)
    }

    private static func addBGJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softRatGuardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGJStems(on root: SCNNode) {
        if root.childNode(withName: "htBGJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softRatGuardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softRatGuardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGJBees(on root: SCNNode) {
        if root.childNode(withName: "htBGJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softRatGuardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGJDew(on root: SCNNode) {
        if root.childNode(withName: "htBGJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softRatGuardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softRatGuardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softRatGuardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGJStone(on root: SCNNode) {
        if root.childNode(withName: "htBGJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softRatGuardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBGJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRatGuardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBGJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRatGuardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGJBase(on root: SCNNode) {
        if root.childNode(withName: "htBGJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRatGuardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softRatGuardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRatGuardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
