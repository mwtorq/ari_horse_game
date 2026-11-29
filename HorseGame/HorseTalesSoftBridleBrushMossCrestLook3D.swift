import SceneKit
import UIKit

/// Soft HT SoftBridleBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHONBlooms(on: root)
        addHONStems(on: root)
        addHONLeaves(on: root)
        addHONBees(on: root)
        addHONDew(on: root)
        addHONGrass(on: root)
        addHONButterfly(on: root)
        addHONStone(on: root)
        addHONSoil(on: root)
        addHONCloth(on: root)
        addHONBase(on: root)
        addHONShadow(on: root)
        polishSoftBridleBrushMossCrestMaterials(on: root)
    }

    private static func addHONBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHONBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHONBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHONStems(on root: SCNNode) {
        if root.childNode(withName: "htHONStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHONStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHONLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHONLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHONLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHONBees(on root: SCNNode) {
        if root.childNode(withName: "htHONBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHONBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHONDew(on root: SCNNode) {
        if root.childNode(withName: "htHONDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHONDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHONGrass(on root: SCNNode) {
        if root.childNode(withName: "htHONGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHONGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHONButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHONButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHONButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHONStone(on root: SCNNode) {
        if root.childNode(withName: "htHONStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHONStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHONSoil(on root: SCNNode) {
        if root.childNode(withName: "htHONSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHONSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBridleBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHONCloth(on root: SCNNode) {
        if root.childNode(withName: "htHONCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHONCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBridleBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHONBase(on root: SCNNode) {
        if root.childNode(withName: "htHONBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHONBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBridleBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHONShadow(on root: SCNNode) {
        if root.childNode(withName: "htHONShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHONShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBridleBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
