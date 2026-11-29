import SceneKit
import UIKit

/// Soft HT SoftManeBraidBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManeBraidBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFSJBlooms(on: root)
        addFSJStems(on: root)
        addFSJLeaves(on: root)
        addFSJBees(on: root)
        addFSJDew(on: root)
        addFSJGrass(on: root)
        addFSJButterfly(on: root)
        addFSJStone(on: root)
        addFSJSoil(on: root)
        addFSJCloth(on: root)
        addFSJBase(on: root)
        addFSJShadow(on: root)
        polishSoftManeBraidBarnMossCrestMaterials(on: root)
    }

    private static func addFSJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFSJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softManeBraidBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSJStems(on root: SCNNode) {
        if root.childNode(withName: "htFSJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softManeBraidBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFSJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softManeBraidBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFSJBees(on root: SCNNode) {
        if root.childNode(withName: "htFSJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softManeBraidBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSJDew(on root: SCNNode) {
        if root.childNode(withName: "htFSJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softManeBraidBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFSJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFSJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softManeBraidBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFSJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFSJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softManeBraidBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFSJStone(on root: SCNNode) {
        if root.childNode(withName: "htFSJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softManeBraidBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFSJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFSJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softManeBraidBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFSJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softManeBraidBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSJBase(on root: SCNNode) {
        if root.childNode(withName: "htFSJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softManeBraidBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFSJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFSJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFSJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softManeBraidBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManeBraidBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
