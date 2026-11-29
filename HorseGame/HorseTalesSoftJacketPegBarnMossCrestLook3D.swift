import SceneKit
import UIKit

/// Soft HT SoftJacketPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacketPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIJJBlooms(on: root)
        addIJJStems(on: root)
        addIJJLeaves(on: root)
        addIJJBees(on: root)
        addIJJDew(on: root)
        addIJJGrass(on: root)
        addIJJButterfly(on: root)
        addIJJStone(on: root)
        addIJJSoil(on: root)
        addIJJCloth(on: root)
        addIJJBase(on: root)
        addIJJShadow(on: root)
        polishSoftJacketPegBarnMossCrestMaterials(on: root)
    }

    private static func addIJJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIJJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacketPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJJStems(on root: SCNNode) {
        if root.childNode(withName: "htIJJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacketPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIJJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacketPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIJJBees(on root: SCNNode) {
        if root.childNode(withName: "htIJJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacketPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJJDew(on root: SCNNode) {
        if root.childNode(withName: "htIJJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacketPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIJJGrass(on root: SCNNode) {
        if root.childNode(withName: "htIJJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacketPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIJJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIJJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacketPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIJJStone(on root: SCNNode) {
        if root.childNode(withName: "htIJJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacketPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIJJSoil(on root: SCNNode) {
        if root.childNode(withName: "htIJJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJacketPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJJCloth(on root: SCNNode) {
        if root.childNode(withName: "htIJJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJacketPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJJBase(on root: SCNNode) {
        if root.childNode(withName: "htIJJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJacketPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIJJShadow(on root: SCNNode) {
        if root.childNode(withName: "htIJJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIJJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softJacketPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacketPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
