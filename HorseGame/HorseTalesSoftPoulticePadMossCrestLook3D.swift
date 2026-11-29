import SceneKit
import UIKit

/// Soft HT SoftPoulticePadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoulticePadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBSBlooms(on: root)
        addBBSStems(on: root)
        addBBSLeaves(on: root)
        addBBSBees(on: root)
        addBBSDew(on: root)
        addBBSGrass(on: root)
        addBBSButterfly(on: root)
        addBBSStone(on: root)
        addBBSSoil(on: root)
        addBBSCloth(on: root)
        addBBSBase(on: root)
        addBBSShadow(on: root)
        polishSoftPoulticePadMossCrestMaterials(on: root)
    }

    private static func addBBSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoulticePadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBSStems(on root: SCNNode) {
        if root.childNode(withName: "htBBSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoulticePadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoulticePadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBSBees(on root: SCNNode) {
        if root.childNode(withName: "htBBSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoulticePadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBSDew(on root: SCNNode) {
        if root.childNode(withName: "htBBSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoulticePadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBSGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoulticePadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoulticePadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBSStone(on root: SCNNode) {
        if root.childNode(withName: "htBBSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoulticePadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBSSoil(on root: SCNNode) {
        if root.childNode(withName: "htBBSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPoulticePadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBSCloth(on root: SCNNode) {
        if root.childNode(withName: "htBBSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPoulticePadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBSBase(on root: SCNNode) {
        if root.childNode(withName: "htBBSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPoulticePadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBSShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPoulticePadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoulticePadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
