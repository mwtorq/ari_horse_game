import SceneKit
import UIKit

/// Soft HT FernPatch accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFernPatchLook3D {

    static func applyAll(on root: SCNNode) {
        addFernFronds(on: root)
        addFernSpores(on: root)
        addFernStems(on: root)
        addFernRocks(on: root)
        addFernMoss(on: root)
        addFernDew(on: root)
        addFernSoil(on: root)
        addFernFiddles(on: root)
        addFernTwigs(on: root)
        addFernCloth(on: root)
        addFernBase(on: root)
        addFernShadow(on: root)
        polishFernPatchMaterials(on: root)
    }

    private static func addFernFronds(on root: SCNNode) {
        if root.childNode(withName: "htFernFronds", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFernFronds"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<6 {
            let f = GeometryKit3D.fernPatchFrond(index: i)
            f.position = SCNVector3(p.x - 0.5 + Float(i % 3) * 0.2, 0.25 + Float(i / 3) * 0.1, p.z - 0.6)
            f.eulerAngles.z = Float(i) * 0.2 - 0.5
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addFernSpores(on root: SCNNode) {
        if root.childNode(withName: "htFernSpores", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFernSpores"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let s = GeometryKit3D.fernPatchSpore(index: i)
            s.position = SCNVector3(p.x - 0.55 + Float(i) * 0.08, 0.15, p.z - 0.5)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addFernStems(on root: SCNNode) {
        if root.childNode(withName: "htFernStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFernStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let s = GeometryKit3D.fernPatchStem(index: i)
            s.position = SCNVector3(p.x - 0.55 + Float(i) * 0.15, 0.2, p.z - 0.6)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addFernRocks(on root: SCNNode) {
        if root.childNode(withName: "htFernRocks", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFernRocks"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let r = GeometryKit3D.fernPatchRock(index: i)
            r.position = SCNVector3(p.x - 0.7 + Float(i) * 0.25, 0.08, p.z - 0.5)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addFernMoss(on root: SCNNode) {
        if root.childNode(withName: "htFernMoss", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFernMoss"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let m = GeometryKit3D.fernPatchMoss(index: i)
            m.position = SCNVector3(p.x - 0.6 + Float(i) * 0.12, 0.06, p.z - 0.7)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }

    private static func addFernDew(on root: SCNNode) {
        if root.childNode(withName: "htFernDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFernDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.fernPatchDew(index: i)
            d.position = SCNVector3(p.x - 0.5 + Float(i) * 0.1, 0.4, p.z - 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }

    private static func addFernSoil(on root: SCNNode) {
        if root.childNode(withName: "htFernSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFernSoil"
        let p = WorldCoords3D.place(.forest)
        let s = GeometryKit3D.fernPatchSoil()
        s.position = SCNVector3(p.x - 0.4, 0.04, p.z - 0.6)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addFernFiddles(on root: SCNNode) {
        if root.childNode(withName: "htFernFiddles", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFernFiddles"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let f = GeometryKit3D.fernPatchFiddle(index: i)
            f.position = SCNVector3(p.x - 0.35 + Float(i) * 0.1, 0.2, p.z - 0.7)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addFernTwigs(on root: SCNNode) {
        if root.childNode(withName: "htFernTwigs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFernTwigs"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let t = GeometryKit3D.fernPatchTwig(index: i)
            t.position = SCNVector3(p.x - 0.25 + Float(i) * 0.15, 0.1, p.z - 0.5)
            group.addChildNode(t)
        }
        root.addChildNode(group)
    }

    private static func addFernCloth(on root: SCNNode) {
        if root.childNode(withName: "htFernCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFernCloth"
        let p = WorldCoords3D.place(.forest)
        let c = GeometryKit3D.fernPatchCloth()
        c.position = SCNVector3(p.x - 0.4, 0.03, p.z - 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addFernBase(on root: SCNNode) {
        if root.childNode(withName: "htFernBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFernBase"
        let p = WorldCoords3D.place(.forest)
        let b = GeometryKit3D.fernPatchBase()
        b.position = SCNVector3(p.x - 0.4, 0.01, p.z - 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addFernShadow(on root: SCNNode) {
        if root.childNode(withName: "htFernShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFernShadow"
        let p = WorldCoords3D.place(.forest)
        let sh = GeometryKit3D.fernPatchShadow()
        sh.position = SCNVector3(p.x - 0.4, 0.005, p.z - 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishFernPatchMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
