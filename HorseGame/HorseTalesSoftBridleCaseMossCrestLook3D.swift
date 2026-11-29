import SceneKit
import UIKit

/// Soft HT SoftBridleCaseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleCaseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHOXBlooms(on: root)
        addHOXStems(on: root)
        addHOXLeaves(on: root)
        addHOXBees(on: root)
        addHOXDew(on: root)
        addHOXGrass(on: root)
        addHOXButterfly(on: root)
        addHOXStone(on: root)
        addHOXSoil(on: root)
        addHOXCloth(on: root)
        addHOXBase(on: root)
        addHOXShadow(on: root)
        polishSoftBridleCaseMossCrestMaterials(on: root)
    }

    private static func addHOXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHOXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleCaseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOXStems(on root: SCNNode) {
        if root.childNode(withName: "htHOXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleCaseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHOXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleCaseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHOXBees(on root: SCNNode) {
        if root.childNode(withName: "htHOXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleCaseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOXDew(on root: SCNNode) {
        if root.childNode(withName: "htHOXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleCaseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHOXGrass(on root: SCNNode) {
        if root.childNode(withName: "htHOXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleCaseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHOXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHOXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleCaseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOXStone(on root: SCNNode) {
        if root.childNode(withName: "htHOXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleCaseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOXSoil(on root: SCNNode) {
        if root.childNode(withName: "htHOXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBridleCaseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOXCloth(on root: SCNNode) {
        if root.childNode(withName: "htHOXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBridleCaseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOXBase(on root: SCNNode) {
        if root.childNode(withName: "htHOXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBridleCaseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOXShadow(on root: SCNNode) {
        if root.childNode(withName: "htHOXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBridleCaseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleCaseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
