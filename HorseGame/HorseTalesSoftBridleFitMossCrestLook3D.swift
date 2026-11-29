import SceneKit
import UIKit

/// Soft HT SoftBridleFitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleFitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHOQBlooms(on: root)
        addHOQStems(on: root)
        addHOQLeaves(on: root)
        addHOQBees(on: root)
        addHOQDew(on: root)
        addHOQGrass(on: root)
        addHOQButterfly(on: root)
        addHOQStone(on: root)
        addHOQSoil(on: root)
        addHOQCloth(on: root)
        addHOQBase(on: root)
        addHOQShadow(on: root)
        polishSoftBridleFitMossCrestMaterials(on: root)
    }

    private static func addHOQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHOQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleFitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOQStems(on root: SCNNode) {
        if root.childNode(withName: "htHOQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleFitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHOQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleFitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHOQBees(on root: SCNNode) {
        if root.childNode(withName: "htHOQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleFitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOQDew(on root: SCNNode) {
        if root.childNode(withName: "htHOQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleFitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHOQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHOQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleFitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHOQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHOQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleFitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOQStone(on root: SCNNode) {
        if root.childNode(withName: "htHOQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleFitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHOQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBridleFitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHOQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBridleFitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOQBase(on root: SCNNode) {
        if root.childNode(withName: "htHOQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBridleFitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHOQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBridleFitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleFitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
