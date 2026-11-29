import SceneKit
import UIKit

/// Soft HT SoftBuckleHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKPFBlooms(on: root)
        addKPFStems(on: root)
        addKPFLeaves(on: root)
        addKPFBees(on: root)
        addKPFDew(on: root)
        addKPFGrass(on: root)
        addKPFButterfly(on: root)
        addKPFStone(on: root)
        addKPFSoil(on: root)
        addKPFCloth(on: root)
        addKPFBase(on: root)
        addKPFShadow(on: root)
        polishSoftBuckleHangerMossCrestMaterials(on: root)
    }

    private static func addKPFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKPFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPFStems(on root: SCNNode) {
        if root.childNode(withName: "htKPFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKPFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKPFBees(on root: SCNNode) {
        if root.childNode(withName: "htKPFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPFDew(on root: SCNNode) {
        if root.childNode(withName: "htKPFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKPFGrass(on root: SCNNode) {
        if root.childNode(withName: "htKPFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKPFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKPFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPFStone(on root: SCNNode) {
        if root.childNode(withName: "htKPFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPFSoil(on root: SCNNode) {
        if root.childNode(withName: "htKPFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBuckleHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPFCloth(on root: SCNNode) {
        if root.childNode(withName: "htKPFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBuckleHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPFBase(on root: SCNNode) {
        if root.childNode(withName: "htKPFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBuckleHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPFShadow(on root: SCNNode) {
        if root.childNode(withName: "htKPFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBuckleHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
