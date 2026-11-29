import SceneKit
import UIKit

/// Soft HT SoftBucklePegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBucklePegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKPCBlooms(on: root)
        addKPCStems(on: root)
        addKPCLeaves(on: root)
        addKPCBees(on: root)
        addKPCDew(on: root)
        addKPCGrass(on: root)
        addKPCButterfly(on: root)
        addKPCStone(on: root)
        addKPCSoil(on: root)
        addKPCCloth(on: root)
        addKPCBase(on: root)
        addKPCShadow(on: root)
        polishSoftBucklePegBarnMossCrestMaterials(on: root)
    }

    private static func addKPCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKPCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBucklePegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPCStems(on root: SCNNode) {
        if root.childNode(withName: "htKPCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBucklePegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKPCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBucklePegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKPCBees(on root: SCNNode) {
        if root.childNode(withName: "htKPCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBucklePegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPCDew(on root: SCNNode) {
        if root.childNode(withName: "htKPCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBucklePegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKPCGrass(on root: SCNNode) {
        if root.childNode(withName: "htKPCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBucklePegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKPCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKPCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBucklePegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPCStone(on root: SCNNode) {
        if root.childNode(withName: "htKPCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBucklePegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPCSoil(on root: SCNNode) {
        if root.childNode(withName: "htKPCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBucklePegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPCCloth(on root: SCNNode) {
        if root.childNode(withName: "htKPCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBucklePegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPCBase(on root: SCNNode) {
        if root.childNode(withName: "htKPCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBucklePegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPCShadow(on root: SCNNode) {
        if root.childNode(withName: "htKPCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBucklePegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBucklePegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
