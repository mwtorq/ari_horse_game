import SceneKit
import UIKit

/// Soft HT SoftBridlePathMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridlePathMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSxeBlooms(on: root)
        addSxeStems(on: root)
        addSxeLeaves(on: root)
        addSxeBees(on: root)
        addSxeDew(on: root)
        addSxeGrass(on: root)
        addSxeButterfly(on: root)
        addSxeStone(on: root)
        addSxeSoil(on: root)
        addSxeCloth(on: root)
        addSxeBase(on: root)
        addSxeShadow(on: root)
        polishSoftBridlePathMossCrestMaterials(on: root)
    }

    private static func addSxeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSxeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxeBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridlePathMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSxeStems(on root: SCNNode) {
        if root.childNode(withName: "htSxeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxeStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridlePathMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSxeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSxeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxeLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridlePathMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSxeBees(on root: SCNNode) {
        if root.childNode(withName: "htSxeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxeBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridlePathMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSxeDew(on root: SCNNode) {
        if root.childNode(withName: "htSxeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxeDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridlePathMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSxeGrass(on root: SCNNode) {
        if root.childNode(withName: "htSxeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxeGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridlePathMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSxeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSxeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxeButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridlePathMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSxeStone(on root: SCNNode) {
        if root.childNode(withName: "htSxeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxeStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridlePathMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSxeSoil(on root: SCNNode) {
        if root.childNode(withName: "htSxeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxeSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBridlePathMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSxeCloth(on root: SCNNode) {
        if root.childNode(withName: "htSxeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxeCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBridlePathMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSxeBase(on root: SCNNode) {
        if root.childNode(withName: "htSxeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxeBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBridlePathMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSxeShadow(on root: SCNNode) {
        if root.childNode(withName: "htSxeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSxeShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBridlePathMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridlePathMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
