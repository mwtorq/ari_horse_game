import SceneKit
import UIKit

/// Soft HT SoftStallKitCartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallKitCartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHIZBlooms(on: root)
        addHIZStems(on: root)
        addHIZLeaves(on: root)
        addHIZBees(on: root)
        addHIZDew(on: root)
        addHIZGrass(on: root)
        addHIZButterfly(on: root)
        addHIZStone(on: root)
        addHIZSoil(on: root)
        addHIZCloth(on: root)
        addHIZBase(on: root)
        addHIZShadow(on: root)
        polishSoftStallKitCartMossCrestMaterials(on: root)
    }

    private static func addHIZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHIZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallKitCartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIZStems(on root: SCNNode) {
        if root.childNode(withName: "htHIZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallKitCartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHIZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallKitCartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHIZBees(on root: SCNNode) {
        if root.childNode(withName: "htHIZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallKitCartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIZDew(on root: SCNNode) {
        if root.childNode(withName: "htHIZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallKitCartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHIZGrass(on root: SCNNode) {
        if root.childNode(withName: "htHIZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallKitCartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHIZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHIZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallKitCartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIZStone(on root: SCNNode) {
        if root.childNode(withName: "htHIZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallKitCartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIZSoil(on root: SCNNode) {
        if root.childNode(withName: "htHIZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStallKitCartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIZCloth(on root: SCNNode) {
        if root.childNode(withName: "htHIZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStallKitCartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIZBase(on root: SCNNode) {
        if root.childNode(withName: "htHIZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStallKitCartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIZShadow(on root: SCNNode) {
        if root.childNode(withName: "htHIZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStallKitCartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallKitCartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
