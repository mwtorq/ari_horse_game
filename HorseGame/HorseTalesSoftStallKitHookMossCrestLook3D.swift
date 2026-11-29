import SceneKit
import UIKit

/// Soft HT SoftStallKitHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHJQBlooms(on: root)
        addHJQStems(on: root)
        addHJQLeaves(on: root)
        addHJQBees(on: root)
        addHJQDew(on: root)
        addHJQGrass(on: root)
        addHJQButterfly(on: root)
        addHJQStone(on: root)
        addHJQSoil(on: root)
        addHJQCloth(on: root)
        addHJQBase(on: root)
        addHJQShadow(on: root)
        polishSoftStallKitHookMossCrestMaterials(on: root)
    }

    private static func addHJQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHJQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJQStems(on root: SCNNode) {
        if root.childNode(withName: "htHJQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHJQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHJQBees(on root: SCNNode) {
        if root.childNode(withName: "htHJQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJQDew(on root: SCNNode) {
        if root.childNode(withName: "htHJQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHJQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHJQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHJQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHJQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHJQStone(on root: SCNNode) {
        if root.childNode(withName: "htHJQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHJQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHJQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStallKitHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHJQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStallKitHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJQBase(on root: SCNNode) {
        if root.childNode(withName: "htHJQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStallKitHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHJQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHJQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHJQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softStallKitHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
