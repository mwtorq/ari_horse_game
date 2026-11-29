import SceneKit
import UIKit

/// Soft HT SoftBridleBuckleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleBuckleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHODBlooms(on: root)
        addHODStems(on: root)
        addHODLeaves(on: root)
        addHODBees(on: root)
        addHODDew(on: root)
        addHODGrass(on: root)
        addHODButterfly(on: root)
        addHODStone(on: root)
        addHODSoil(on: root)
        addHODCloth(on: root)
        addHODBase(on: root)
        addHODShadow(on: root)
        polishSoftBridleBuckleMossCrestMaterials(on: root)
    }

    private static func addHODBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHODBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHODBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleBuckleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHODStems(on root: SCNNode) {
        if root.childNode(withName: "htHODStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHODStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleBuckleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHODLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHODLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHODLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleBuckleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHODBees(on root: SCNNode) {
        if root.childNode(withName: "htHODBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHODBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleBuckleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHODDew(on root: SCNNode) {
        if root.childNode(withName: "htHODDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHODDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleBuckleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHODGrass(on root: SCNNode) {
        if root.childNode(withName: "htHODGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHODGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleBuckleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHODButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHODButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHODButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleBuckleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHODStone(on root: SCNNode) {
        if root.childNode(withName: "htHODStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHODStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleBuckleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHODSoil(on root: SCNNode) {
        if root.childNode(withName: "htHODSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHODSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBridleBuckleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHODCloth(on root: SCNNode) {
        if root.childNode(withName: "htHODCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHODCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBridleBuckleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHODBase(on root: SCNNode) {
        if root.childNode(withName: "htHODBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHODBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBridleBuckleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHODShadow(on root: SCNNode) {
        if root.childNode(withName: "htHODShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHODShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBridleBuckleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleBuckleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
