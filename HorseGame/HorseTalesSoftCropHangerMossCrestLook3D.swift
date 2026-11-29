import SceneKit
import UIKit

/// Soft HT SoftCropHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCropHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIBFBlooms(on: root)
        addIBFStems(on: root)
        addIBFLeaves(on: root)
        addIBFBees(on: root)
        addIBFDew(on: root)
        addIBFGrass(on: root)
        addIBFButterfly(on: root)
        addIBFStone(on: root)
        addIBFSoil(on: root)
        addIBFCloth(on: root)
        addIBFBase(on: root)
        addIBFShadow(on: root)
        polishSoftCropHangerMossCrestMaterials(on: root)
    }

    private static func addIBFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIBFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCropHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBFStems(on root: SCNNode) {
        if root.childNode(withName: "htIBFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCropHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIBFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCropHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIBFBees(on root: SCNNode) {
        if root.childNode(withName: "htIBFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCropHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBFDew(on root: SCNNode) {
        if root.childNode(withName: "htIBFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCropHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIBFGrass(on root: SCNNode) {
        if root.childNode(withName: "htIBFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCropHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIBFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIBFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCropHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBFStone(on root: SCNNode) {
        if root.childNode(withName: "htIBFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCropHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBFSoil(on root: SCNNode) {
        if root.childNode(withName: "htIBFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCropHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBFCloth(on root: SCNNode) {
        if root.childNode(withName: "htIBFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCropHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBFBase(on root: SCNNode) {
        if root.childNode(withName: "htIBFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCropHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBFShadow(on root: SCNNode) {
        if root.childNode(withName: "htIBFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCropHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCropHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
