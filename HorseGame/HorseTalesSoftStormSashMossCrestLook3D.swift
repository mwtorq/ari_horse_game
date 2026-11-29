import SceneKit
import UIKit

/// Soft HT SoftStormSashMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStormSashMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLajBlooms(on: root)
        addLajStems(on: root)
        addLajLeaves(on: root)
        addLajBees(on: root)
        addLajDew(on: root)
        addLajGrass(on: root)
        addLajButterfly(on: root)
        addLajStone(on: root)
        addLajSoil(on: root)
        addLajCloth(on: root)
        addLajBase(on: root)
        addLajShadow(on: root)
        polishSoftStormSashMossCrestMaterials(on: root)
    }

    private static func addLajBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLajBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLajBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStormSashMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLajStems(on root: SCNNode) {
        if root.childNode(withName: "htLajStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLajStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStormSashMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLajLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLajLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLajLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStormSashMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLajBees(on root: SCNNode) {
        if root.childNode(withName: "htLajBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLajBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStormSashMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLajDew(on root: SCNNode) {
        if root.childNode(withName: "htLajDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLajDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStormSashMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLajGrass(on root: SCNNode) {
        if root.childNode(withName: "htLajGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLajGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStormSashMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLajButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLajButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLajButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStormSashMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLajStone(on root: SCNNode) {
        if root.childNode(withName: "htLajStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLajStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStormSashMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLajSoil(on root: SCNNode) {
        if root.childNode(withName: "htLajSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLajSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStormSashMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLajCloth(on root: SCNNode) {
        if root.childNode(withName: "htLajCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLajCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStormSashMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLajBase(on root: SCNNode) {
        if root.childNode(withName: "htLajBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLajBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStormSashMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLajShadow(on root: SCNNode) {
        if root.childNode(withName: "htLajShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLajShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStormSashMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStormSashMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
