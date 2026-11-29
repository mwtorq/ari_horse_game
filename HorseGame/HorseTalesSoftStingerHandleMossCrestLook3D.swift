import SceneKit
import UIKit

/// Soft HT SoftStingerHandleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStingerHandleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEHZBlooms(on: root)
        addEHZStems(on: root)
        addEHZLeaves(on: root)
        addEHZBees(on: root)
        addEHZDew(on: root)
        addEHZGrass(on: root)
        addEHZButterfly(on: root)
        addEHZStone(on: root)
        addEHZSoil(on: root)
        addEHZCloth(on: root)
        addEHZBase(on: root)
        addEHZShadow(on: root)
        polishSoftStingerHandleMossCrestMaterials(on: root)
    }

    private static func addEHZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEHZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHZBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStingerHandleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHZStems(on root: SCNNode) {
        if root.childNode(withName: "htEHZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHZStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStingerHandleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEHZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHZLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStingerHandleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEHZBees(on root: SCNNode) {
        if root.childNode(withName: "htEHZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHZBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStingerHandleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHZDew(on root: SCNNode) {
        if root.childNode(withName: "htEHZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHZDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStingerHandleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEHZGrass(on root: SCNNode) {
        if root.childNode(withName: "htEHZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHZGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStingerHandleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEHZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEHZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHZButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStingerHandleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEHZStone(on root: SCNNode) {
        if root.childNode(withName: "htEHZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHZStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStingerHandleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEHZSoil(on root: SCNNode) {
        if root.childNode(withName: "htEHZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHZSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStingerHandleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHZCloth(on root: SCNNode) {
        if root.childNode(withName: "htEHZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHZCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStingerHandleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHZBase(on root: SCNNode) {
        if root.childNode(withName: "htEHZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHZBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStingerHandleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEHZShadow(on root: SCNNode) {
        if root.childNode(withName: "htEHZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEHZShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStingerHandleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStingerHandleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
