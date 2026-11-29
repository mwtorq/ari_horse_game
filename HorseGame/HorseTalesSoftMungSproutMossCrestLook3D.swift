import SceneKit
import UIKit

/// Soft HT SoftMungSproutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMungSproutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADJBlooms(on: root)
        addADJStems(on: root)
        addADJLeaves(on: root)
        addADJBees(on: root)
        addADJDew(on: root)
        addADJGrass(on: root)
        addADJButterfly(on: root)
        addADJStone(on: root)
        addADJSoil(on: root)
        addADJCloth(on: root)
        addADJBase(on: root)
        addADJShadow(on: root)
        polishSoftMungSproutMossCrestMaterials(on: root)
    }

    private static func addADJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softMungSproutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADJStems(on root: SCNNode) {
        if root.childNode(withName: "htADJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softMungSproutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htADJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softMungSproutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADJBees(on root: SCNNode) {
        if root.childNode(withName: "htADJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softMungSproutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADJDew(on root: SCNNode) {
        if root.childNode(withName: "htADJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softMungSproutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADJGrass(on root: SCNNode) {
        if root.childNode(withName: "htADJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softMungSproutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softMungSproutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADJStone(on root: SCNNode) {
        if root.childNode(withName: "htADJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softMungSproutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADJSoil(on root: SCNNode) {
        if root.childNode(withName: "htADJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMungSproutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADJCloth(on root: SCNNode) {
        if root.childNode(withName: "htADJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMungSproutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADJBase(on root: SCNNode) {
        if root.childNode(withName: "htADJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMungSproutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADJShadow(on root: SCNNode) {
        if root.childNode(withName: "htADJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softMungSproutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMungSproutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
