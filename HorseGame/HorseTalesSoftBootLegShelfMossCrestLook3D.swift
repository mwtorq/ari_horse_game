import SceneKit
import UIKit

/// Soft HT SoftBootLegShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTJBlooms(on: root)
        addHTJStems(on: root)
        addHTJLeaves(on: root)
        addHTJBees(on: root)
        addHTJDew(on: root)
        addHTJGrass(on: root)
        addHTJButterfly(on: root)
        addHTJStone(on: root)
        addHTJSoil(on: root)
        addHTJCloth(on: root)
        addHTJBase(on: root)
        addHTJShadow(on: root)
        polishSoftBootLegShelfMossCrestMaterials(on: root)
    }

    private static func addHTJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTJStems(on root: SCNNode) {
        if root.childNode(withName: "htHTJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTJBees(on root: SCNNode) {
        if root.childNode(withName: "htHTJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTJDew(on root: SCNNode) {
        if root.childNode(withName: "htHTJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTJStone(on root: SCNNode) {
        if root.childNode(withName: "htHTJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHTJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootLegShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHTJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootLegShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTJBase(on root: SCNNode) {
        if root.childNode(withName: "htHTJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootLegShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootLegShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
