import SceneKit
import UIKit

/// Soft HT SoftBitOilBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitOilBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZNBlooms(on: root)
        addHZNStems(on: root)
        addHZNLeaves(on: root)
        addHZNBees(on: root)
        addHZNDew(on: root)
        addHZNGrass(on: root)
        addHZNButterfly(on: root)
        addHZNStone(on: root)
        addHZNSoil(on: root)
        addHZNCloth(on: root)
        addHZNBase(on: root)
        addHZNShadow(on: root)
        polishSoftBitOilBarnMossCrestMaterials(on: root)
    }

    private static func addHZNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitOilBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZNStems(on root: SCNNode) {
        if root.childNode(withName: "htHZNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitOilBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitOilBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZNBees(on root: SCNNode) {
        if root.childNode(withName: "htHZNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitOilBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZNDew(on root: SCNNode) {
        if root.childNode(withName: "htHZNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitOilBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZNGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitOilBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitOilBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZNStone(on root: SCNNode) {
        if root.childNode(withName: "htHZNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitOilBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZNSoil(on root: SCNNode) {
        if root.childNode(withName: "htHZNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitOilBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZNCloth(on root: SCNNode) {
        if root.childNode(withName: "htHZNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitOilBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZNBase(on root: SCNNode) {
        if root.childNode(withName: "htHZNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitOilBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZNShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBitOilBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitOilBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
