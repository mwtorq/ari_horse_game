import SceneKit
import UIKit

/// Soft HT SoftMartingaleRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXUBlooms(on: root)
        addHXUStems(on: root)
        addHXULeaves(on: root)
        addHXUBees(on: root)
        addHXUDew(on: root)
        addHXUGrass(on: root)
        addHXUButterfly(on: root)
        addHXUStone(on: root)
        addHXUSoil(on: root)
        addHXUCloth(on: root)
        addHXUBase(on: root)
        addHXUShadow(on: root)
        polishSoftMartingaleRackMossCrestMaterials(on: root)
    }

    private static func addHXUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXUStems(on root: SCNNode) {
        if root.childNode(withName: "htHXUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXUBees(on root: SCNNode) {
        if root.childNode(withName: "htHXUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXUDew(on root: SCNNode) {
        if root.childNode(withName: "htHXUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXUStone(on root: SCNNode) {
        if root.childNode(withName: "htHXUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHXUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMartingaleRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHXUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMartingaleRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXUBase(on root: SCNNode) {
        if root.childNode(withName: "htHXUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMartingaleRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softMartingaleRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
