import SceneKit
import UIKit

/// Soft HT SoftNeedleTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDJBlooms(on: root)
        addKDJStems(on: root)
        addKDJLeaves(on: root)
        addKDJBees(on: root)
        addKDJDew(on: root)
        addKDJGrass(on: root)
        addKDJButterfly(on: root)
        addKDJStone(on: root)
        addKDJSoil(on: root)
        addKDJCloth(on: root)
        addKDJBase(on: root)
        addKDJShadow(on: root)
        polishSoftNeedleTrayBarnMossCrestMaterials(on: root)
    }

    private static func addKDJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDJStems(on root: SCNNode) {
        if root.childNode(withName: "htKDJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDJBees(on root: SCNNode) {
        if root.childNode(withName: "htKDJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDJDew(on root: SCNNode) {
        if root.childNode(withName: "htKDJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDJGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDJStone(on root: SCNNode) {
        if root.childNode(withName: "htKDJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDJSoil(on root: SCNNode) {
        if root.childNode(withName: "htKDJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDJCloth(on root: SCNNode) {
        if root.childNode(withName: "htKDJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDJBase(on root: SCNNode) {
        if root.childNode(withName: "htKDJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDJShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softNeedleTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
