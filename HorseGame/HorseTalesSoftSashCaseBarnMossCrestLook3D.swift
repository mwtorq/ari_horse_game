import SceneKit
import UIKit

/// Soft HT SoftSashCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITJBlooms(on: root)
        addITJStems(on: root)
        addITJLeaves(on: root)
        addITJBees(on: root)
        addITJDew(on: root)
        addITJGrass(on: root)
        addITJButterfly(on: root)
        addITJStone(on: root)
        addITJSoil(on: root)
        addITJCloth(on: root)
        addITJBase(on: root)
        addITJShadow(on: root)
        polishSoftSashCaseBarnMossCrestMaterials(on: root)
    }

    private static func addITJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITJStems(on root: SCNNode) {
        if root.childNode(withName: "htITJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htITJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITJBees(on root: SCNNode) {
        if root.childNode(withName: "htITJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITJDew(on root: SCNNode) {
        if root.childNode(withName: "htITJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITJGrass(on root: SCNNode) {
        if root.childNode(withName: "htITJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITJStone(on root: SCNNode) {
        if root.childNode(withName: "htITJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITJSoil(on root: SCNNode) {
        if root.childNode(withName: "htITJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSashCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITJCloth(on root: SCNNode) {
        if root.childNode(withName: "htITJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSashCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITJBase(on root: SCNNode) {
        if root.childNode(withName: "htITJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSashCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITJShadow(on root: SCNNode) {
        if root.childNode(withName: "htITJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSashCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
