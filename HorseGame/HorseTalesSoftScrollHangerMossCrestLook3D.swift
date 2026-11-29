import SceneKit
import UIKit

/// Soft HT SoftScrollHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJFBlooms(on: root)
        addJJFStems(on: root)
        addJJFLeaves(on: root)
        addJJFBees(on: root)
        addJJFDew(on: root)
        addJJFGrass(on: root)
        addJJFButterfly(on: root)
        addJJFStone(on: root)
        addJJFSoil(on: root)
        addJJFCloth(on: root)
        addJJFBase(on: root)
        addJJFShadow(on: root)
        polishSoftScrollHangerMossCrestMaterials(on: root)
    }

    private static func addJJFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJFStems(on root: SCNNode) {
        if root.childNode(withName: "htJJFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJFBees(on root: SCNNode) {
        if root.childNode(withName: "htJJFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJFDew(on root: SCNNode) {
        if root.childNode(withName: "htJJFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJFGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJFStone(on root: SCNNode) {
        if root.childNode(withName: "htJJFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJFSoil(on root: SCNNode) {
        if root.childNode(withName: "htJJFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScrollHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJFCloth(on root: SCNNode) {
        if root.childNode(withName: "htJJFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScrollHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJFBase(on root: SCNNode) {
        if root.childNode(withName: "htJJFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScrollHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJFShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softScrollHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
