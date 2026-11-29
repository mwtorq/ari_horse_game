import SceneKit
import UIKit

/// Soft HT SoftPushPinAssortMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPushPinAssortMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESTBlooms(on: root)
        addESTStems(on: root)
        addESTLeaves(on: root)
        addESTBees(on: root)
        addESTDew(on: root)
        addESTGrass(on: root)
        addESTButterfly(on: root)
        addESTStone(on: root)
        addESTSoil(on: root)
        addESTCloth(on: root)
        addESTBase(on: root)
        addESTShadow(on: root)
        polishSoftPushPinAssortMossCrestMaterials(on: root)
    }

    private static func addESTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htESTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPushPinAssortMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESTStems(on root: SCNNode) {
        if root.childNode(withName: "htESTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPushPinAssortMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htESTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPushPinAssortMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESTBees(on root: SCNNode) {
        if root.childNode(withName: "htESTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPushPinAssortMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESTDew(on root: SCNNode) {
        if root.childNode(withName: "htESTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPushPinAssortMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESTGrass(on root: SCNNode) {
        if root.childNode(withName: "htESTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPushPinAssortMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPushPinAssortMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESTStone(on root: SCNNode) {
        if root.childNode(withName: "htESTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPushPinAssortMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESTSoil(on root: SCNNode) {
        if root.childNode(withName: "htESTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPushPinAssortMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESTCloth(on root: SCNNode) {
        if root.childNode(withName: "htESTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPushPinAssortMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESTBase(on root: SCNNode) {
        if root.childNode(withName: "htESTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPushPinAssortMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESTShadow(on root: SCNNode) {
        if root.childNode(withName: "htESTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPushPinAssortMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPushPinAssortMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
