import SceneKit
import UIKit

/// Soft HT SoftReinsWebRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinsWebRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMFBlooms(on: root)
        addGMFStems(on: root)
        addGMFLeaves(on: root)
        addGMFBees(on: root)
        addGMFDew(on: root)
        addGMFGrass(on: root)
        addGMFButterfly(on: root)
        addGMFStone(on: root)
        addGMFSoil(on: root)
        addGMFCloth(on: root)
        addGMFBase(on: root)
        addGMFShadow(on: root)
        polishSoftReinsWebRaceMossCrestMaterials(on: root)
    }

    private static func addGMFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinsWebRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMFStems(on root: SCNNode) {
        if root.childNode(withName: "htGMFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinsWebRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinsWebRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMFBees(on root: SCNNode) {
        if root.childNode(withName: "htGMFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinsWebRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMFDew(on root: SCNNode) {
        if root.childNode(withName: "htGMFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinsWebRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMFGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinsWebRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinsWebRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMFStone(on root: SCNNode) {
        if root.childNode(withName: "htGMFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinsWebRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMFSoil(on root: SCNNode) {
        if root.childNode(withName: "htGMFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinsWebRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMFCloth(on root: SCNNode) {
        if root.childNode(withName: "htGMFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinsWebRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMFBase(on root: SCNNode) {
        if root.childNode(withName: "htGMFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinsWebRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMFShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softReinsWebRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinsWebRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
