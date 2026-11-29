import SceneKit
import UIKit

/// Soft HT SoftSlackTubMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlackTubMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDJBlooms(on: root)
        addCDJStems(on: root)
        addCDJLeaves(on: root)
        addCDJBees(on: root)
        addCDJDew(on: root)
        addCDJGrass(on: root)
        addCDJButterfly(on: root)
        addCDJStone(on: root)
        addCDJSoil(on: root)
        addCDJCloth(on: root)
        addCDJBase(on: root)
        addCDJShadow(on: root)
        polishSoftSlackTubMossCrestMaterials(on: root)
    }

    private static func addCDJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDJBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlackTubMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDJStems(on root: SCNNode) {
        if root.childNode(withName: "htCDJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDJStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlackTubMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDJLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlackTubMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDJBees(on root: SCNNode) {
        if root.childNode(withName: "htCDJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDJBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlackTubMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDJDew(on root: SCNNode) {
        if root.childNode(withName: "htCDJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDJDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlackTubMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDJGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlackTubMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDJButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlackTubMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDJStone(on root: SCNNode) {
        if root.childNode(withName: "htCDJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDJStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlackTubMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCDJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDJSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlackTubMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCDJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDJCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlackTubMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDJBase(on root: SCNNode) {
        if root.childNode(withName: "htCDJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDJBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlackTubMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDJShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSlackTubMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlackTubMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
