import SceneKit
import UIKit

/// Soft HT SoftCamBuckleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCamBuckleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCPCBlooms(on: root)
        addCPCStems(on: root)
        addCPCLeaves(on: root)
        addCPCBees(on: root)
        addCPCDew(on: root)
        addCPCGrass(on: root)
        addCPCButterfly(on: root)
        addCPCStone(on: root)
        addCPCSoil(on: root)
        addCPCCloth(on: root)
        addCPCBase(on: root)
        addCPCShadow(on: root)
        polishSoftCamBuckleMossCrestMaterials(on: root)
    }

    private static func addCPCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCPCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCamBuckleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPCStems(on root: SCNNode) {
        if root.childNode(withName: "htCPCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCamBuckleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCPCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCamBuckleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCPCBees(on root: SCNNode) {
        if root.childNode(withName: "htCPCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCamBuckleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPCDew(on root: SCNNode) {
        if root.childNode(withName: "htCPCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCamBuckleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCPCGrass(on root: SCNNode) {
        if root.childNode(withName: "htCPCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCamBuckleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCPCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCPCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCamBuckleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCPCStone(on root: SCNNode) {
        if root.childNode(withName: "htCPCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCamBuckleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCPCSoil(on root: SCNNode) {
        if root.childNode(withName: "htCPCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCamBuckleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPCCloth(on root: SCNNode) {
        if root.childNode(withName: "htCPCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCamBuckleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPCBase(on root: SCNNode) {
        if root.childNode(withName: "htCPCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCamBuckleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCPCShadow(on root: SCNNode) {
        if root.childNode(withName: "htCPCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCPCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCamBuckleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCamBuckleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
