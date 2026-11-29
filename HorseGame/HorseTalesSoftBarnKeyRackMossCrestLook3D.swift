import SceneKit
import UIKit

/// Soft HT SoftBarnKeyRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnKeyRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPJBlooms(on: root)
        addGPJStems(on: root)
        addGPJLeaves(on: root)
        addGPJBees(on: root)
        addGPJDew(on: root)
        addGPJGrass(on: root)
        addGPJButterfly(on: root)
        addGPJStone(on: root)
        addGPJSoil(on: root)
        addGPJCloth(on: root)
        addGPJBase(on: root)
        addGPJShadow(on: root)
        polishSoftBarnKeyRackMossCrestMaterials(on: root)
    }

    private static func addGPJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnKeyRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPJStems(on root: SCNNode) {
        if root.childNode(withName: "htGPJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnKeyRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnKeyRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPJBees(on root: SCNNode) {
        if root.childNode(withName: "htGPJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnKeyRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPJDew(on root: SCNNode) {
        if root.childNode(withName: "htGPJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnKeyRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPJGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnKeyRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnKeyRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPJStone(on root: SCNNode) {
        if root.childNode(withName: "htGPJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnKeyRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPJSoil(on root: SCNNode) {
        if root.childNode(withName: "htGPJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnKeyRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPJCloth(on root: SCNNode) {
        if root.childNode(withName: "htGPJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnKeyRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPJBase(on root: SCNNode) {
        if root.childNode(withName: "htGPJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnKeyRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPJShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnKeyRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnKeyRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
