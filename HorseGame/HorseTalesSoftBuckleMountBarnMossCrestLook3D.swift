import SceneKit
import UIKit

/// Soft HT SoftBuckleMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKPMBlooms(on: root)
        addKPMStems(on: root)
        addKPMLeaves(on: root)
        addKPMBees(on: root)
        addKPMDew(on: root)
        addKPMGrass(on: root)
        addKPMButterfly(on: root)
        addKPMStone(on: root)
        addKPMSoil(on: root)
        addKPMCloth(on: root)
        addKPMBase(on: root)
        addKPMShadow(on: root)
        polishSoftBuckleMountBarnMossCrestMaterials(on: root)
    }

    private static func addKPMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKPMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPMStems(on root: SCNNode) {
        if root.childNode(withName: "htKPMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKPMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKPMBees(on root: SCNNode) {
        if root.childNode(withName: "htKPMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPMDew(on root: SCNNode) {
        if root.childNode(withName: "htKPMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKPMGrass(on root: SCNNode) {
        if root.childNode(withName: "htKPMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKPMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKPMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPMStone(on root: SCNNode) {
        if root.childNode(withName: "htKPMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPMSoil(on root: SCNNode) {
        if root.childNode(withName: "htKPMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBuckleMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPMCloth(on root: SCNNode) {
        if root.childNode(withName: "htKPMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBuckleMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPMBase(on root: SCNNode) {
        if root.childNode(withName: "htKPMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBuckleMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPMShadow(on root: SCNNode) {
        if root.childNode(withName: "htKPMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBuckleMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
