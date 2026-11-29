import SceneKit
import UIKit

/// Soft HT SoftStableSpaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableSpaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSOBlooms(on: root)
        addGSOStems(on: root)
        addGSOLeaves(on: root)
        addGSOBees(on: root)
        addGSODew(on: root)
        addGSOGrass(on: root)
        addGSOButterfly(on: root)
        addGSOStone(on: root)
        addGSOSoil(on: root)
        addGSOCloth(on: root)
        addGSOBase(on: root)
        addGSOShadow(on: root)
        polishSoftStableSpaceMossCrestMaterials(on: root)
    }

    private static func addGSOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableSpaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSOStems(on root: SCNNode) {
        if root.childNode(withName: "htGSOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableSpaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableSpaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSOBees(on root: SCNNode) {
        if root.childNode(withName: "htGSOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableSpaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSODew(on root: SCNNode) {
        if root.childNode(withName: "htGSODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableSpaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSOGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableSpaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableSpaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSOStone(on root: SCNNode) {
        if root.childNode(withName: "htGSOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableSpaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSOSoil(on root: SCNNode) {
        if root.childNode(withName: "htGSOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableSpaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSOCloth(on root: SCNNode) {
        if root.childNode(withName: "htGSOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableSpaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSOBase(on root: SCNNode) {
        if root.childNode(withName: "htGSOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableSpaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSOShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStableSpaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableSpaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
