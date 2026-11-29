import SceneKit
import UIKit

/// Soft HT SoftBridleBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHOIBlooms(on: root)
        addHOIStems(on: root)
        addHOILeaves(on: root)
        addHOIBees(on: root)
        addHOIDew(on: root)
        addHOIGrass(on: root)
        addHOIButterfly(on: root)
        addHOIStone(on: root)
        addHOISoil(on: root)
        addHOICloth(on: root)
        addHOIBase(on: root)
        addHOIShadow(on: root)
        polishSoftBridleBagMossCrestMaterials(on: root)
    }

    private static func addHOIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHOIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOIStems(on root: SCNNode) {
        if root.childNode(withName: "htHOIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHOILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHOIBees(on root: SCNNode) {
        if root.childNode(withName: "htHOIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOIDew(on root: SCNNode) {
        if root.childNode(withName: "htHOIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHOIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHOIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHOIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHOIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOIStone(on root: SCNNode) {
        if root.childNode(withName: "htHOIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOISoil(on root: SCNNode) {
        if root.childNode(withName: "htHOISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBridleBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOICloth(on root: SCNNode) {
        if root.childNode(withName: "htHOICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBridleBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOIBase(on root: SCNNode) {
        if root.childNode(withName: "htHOIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBridleBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHOIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBridleBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
