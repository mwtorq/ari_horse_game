import SceneKit
import UIKit

/// Soft HT SoftCenterFinderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCenterFinderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEFJBlooms(on: root)
        addEFJStems(on: root)
        addEFJLeaves(on: root)
        addEFJBees(on: root)
        addEFJDew(on: root)
        addEFJGrass(on: root)
        addEFJButterfly(on: root)
        addEFJStone(on: root)
        addEFJSoil(on: root)
        addEFJCloth(on: root)
        addEFJBase(on: root)
        addEFJShadow(on: root)
        polishSoftCenterFinderMossCrestMaterials(on: root)
    }

    private static func addEFJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEFJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCenterFinderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFJStems(on root: SCNNode) {
        if root.childNode(withName: "htEFJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCenterFinderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEFJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCenterFinderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEFJBees(on root: SCNNode) {
        if root.childNode(withName: "htEFJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCenterFinderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFJDew(on root: SCNNode) {
        if root.childNode(withName: "htEFJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCenterFinderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEFJGrass(on root: SCNNode) {
        if root.childNode(withName: "htEFJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCenterFinderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEFJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEFJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCenterFinderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEFJStone(on root: SCNNode) {
        if root.childNode(withName: "htEFJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCenterFinderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEFJSoil(on root: SCNNode) {
        if root.childNode(withName: "htEFJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCenterFinderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFJCloth(on root: SCNNode) {
        if root.childNode(withName: "htEFJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCenterFinderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFJBase(on root: SCNNode) {
        if root.childNode(withName: "htEFJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCenterFinderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEFJShadow(on root: SCNNode) {
        if root.childNode(withName: "htEFJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEFJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCenterFinderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCenterFinderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
