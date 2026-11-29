import SceneKit
import UIKit

/// Soft HT SoftArroyoMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArroyoMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGufBlooms(on: root)
        addGufStems(on: root)
        addGufLeaves(on: root)
        addGufBees(on: root)
        addGufDew(on: root)
        addGufGrass(on: root)
        addGufButterfly(on: root)
        addGufStone(on: root)
        addGufSoil(on: root)
        addGufCloth(on: root)
        addGufBase(on: root)
        addGufShadow(on: root)
        polishSoftArroyoMossCrestMaterials(on: root)
    }

    private static func addGufBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGufBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGufBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softArroyoMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGufStems(on root: SCNNode) {
        if root.childNode(withName: "htGufStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGufStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softArroyoMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGufLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGufLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGufLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softArroyoMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGufBees(on root: SCNNode) {
        if root.childNode(withName: "htGufBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGufBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softArroyoMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGufDew(on root: SCNNode) {
        if root.childNode(withName: "htGufDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGufDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softArroyoMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGufGrass(on root: SCNNode) {
        if root.childNode(withName: "htGufGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGufGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softArroyoMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGufButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGufButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGufButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softArroyoMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGufStone(on root: SCNNode) {
        if root.childNode(withName: "htGufStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGufStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softArroyoMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGufSoil(on root: SCNNode) {
        if root.childNode(withName: "htGufSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGufSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArroyoMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGufCloth(on root: SCNNode) {
        if root.childNode(withName: "htGufCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGufCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArroyoMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGufBase(on root: SCNNode) {
        if root.childNode(withName: "htGufBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGufBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArroyoMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGufShadow(on root: SCNNode) {
        if root.childNode(withName: "htGufShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGufShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softArroyoMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArroyoMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
