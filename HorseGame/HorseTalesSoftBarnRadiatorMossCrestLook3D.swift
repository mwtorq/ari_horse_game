import SceneKit
import UIKit

/// Soft HT SoftBarnRadiatorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnRadiatorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGQCBlooms(on: root)
        addGQCStems(on: root)
        addGQCLeaves(on: root)
        addGQCBees(on: root)
        addGQCDew(on: root)
        addGQCGrass(on: root)
        addGQCButterfly(on: root)
        addGQCStone(on: root)
        addGQCSoil(on: root)
        addGQCCloth(on: root)
        addGQCBase(on: root)
        addGQCShadow(on: root)
        polishSoftBarnRadiatorMossCrestMaterials(on: root)
    }

    private static func addGQCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGQCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnRadiatorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQCStems(on root: SCNNode) {
        if root.childNode(withName: "htGQCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnRadiatorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGQCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnRadiatorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGQCBees(on root: SCNNode) {
        if root.childNode(withName: "htGQCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnRadiatorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQCDew(on root: SCNNode) {
        if root.childNode(withName: "htGQCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnRadiatorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGQCGrass(on root: SCNNode) {
        if root.childNode(withName: "htGQCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnRadiatorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGQCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGQCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnRadiatorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGQCStone(on root: SCNNode) {
        if root.childNode(withName: "htGQCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnRadiatorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGQCSoil(on root: SCNNode) {
        if root.childNode(withName: "htGQCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnRadiatorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQCCloth(on root: SCNNode) {
        if root.childNode(withName: "htGQCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnRadiatorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQCBase(on root: SCNNode) {
        if root.childNode(withName: "htGQCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnRadiatorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGQCShadow(on root: SCNNode) {
        if root.childNode(withName: "htGQCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGQCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBarnRadiatorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnRadiatorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
