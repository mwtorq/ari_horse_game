import SceneKit
import UIKit

/// Soft HT SoftShirtRackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtRackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKFBlooms(on: root)
        addIKFStems(on: root)
        addIKFLeaves(on: root)
        addIKFBees(on: root)
        addIKFDew(on: root)
        addIKFGrass(on: root)
        addIKFButterfly(on: root)
        addIKFStone(on: root)
        addIKFSoil(on: root)
        addIKFCloth(on: root)
        addIKFBase(on: root)
        addIKFShadow(on: root)
        polishSoftShirtRackBarnMossCrestMaterials(on: root)
    }

    private static func addIKFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtRackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKFStems(on root: SCNNode) {
        if root.childNode(withName: "htIKFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtRackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtRackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKFBees(on root: SCNNode) {
        if root.childNode(withName: "htIKFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtRackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKFDew(on root: SCNNode) {
        if root.childNode(withName: "htIKFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtRackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKFGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtRackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtRackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKFStone(on root: SCNNode) {
        if root.childNode(withName: "htIKFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtRackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKFSoil(on root: SCNNode) {
        if root.childNode(withName: "htIKFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShirtRackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKFCloth(on root: SCNNode) {
        if root.childNode(withName: "htIKFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShirtRackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKFBase(on root: SCNNode) {
        if root.childNode(withName: "htIKFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShirtRackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKFShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softShirtRackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtRackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
