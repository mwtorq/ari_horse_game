import SceneKit
import UIKit

/// Soft HT SoftThreePointMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreePointMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBUBlooms(on: root)
        addCBUStems(on: root)
        addCBULeaves(on: root)
        addCBUBees(on: root)
        addCBUDew(on: root)
        addCBUGrass(on: root)
        addCBUButterfly(on: root)
        addCBUStone(on: root)
        addCBUSoil(on: root)
        addCBUCloth(on: root)
        addCBUBase(on: root)
        addCBUShadow(on: root)
        polishSoftThreePointMossCrestMaterials(on: root)
    }

    private static func addCBUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreePointMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBUStems(on root: SCNNode) {
        if root.childNode(withName: "htCBUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreePointMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreePointMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBUBees(on root: SCNNode) {
        if root.childNode(withName: "htCBUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreePointMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBUDew(on root: SCNNode) {
        if root.childNode(withName: "htCBUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreePointMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreePointMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreePointMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBUStone(on root: SCNNode) {
        if root.childNode(withName: "htCBUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreePointMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCBUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThreePointMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCBUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThreePointMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBUBase(on root: SCNNode) {
        if root.childNode(withName: "htCBUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThreePointMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softThreePointMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreePointMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
